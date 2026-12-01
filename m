From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgconf-unwrapped: 3.0.10 -> 3.0.11
Date: Tue, 01 Dec 2026 00:49:47 +0000
Message-ID: <592578.r6123201837@nixpkgs.nixlore.dev>
In-Reply-To: <592578@nixpkgs.nixlore.dev>
References: <592578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592578#pullrequestreview-6123201837
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

built `pkgconf` and `pkgconf-lite` on {x86_64,aarch64}-linux. built stage 1 of stdenv on aarch64-darwin (`stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv`) in order to test that `pkgconf-lite` is working well. on x86_64-linux, also built all revdeps we could find with `rg -l 'pkgconf(-unwrapped)?,'`. everything seems fine.

upstream diff and changelog also look fine from a quick read through, other than the things about "security" we commented on above.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
