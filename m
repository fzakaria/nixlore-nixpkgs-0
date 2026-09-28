From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.05] pcre2: 10.48 -> 10.49
Date: Mon, 28 Sep 2026 21:52:37 +0000
Message-ID: <568022.r5345067262@nixpkgs.nixlore.dev>
In-Reply-To: <568022@nixpkgs.nixlore.dev>
References: <568022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568022#pullrequestreview-5345067262
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

looks good to me. as in the original pr, the diff is tiny and looks harmless. built `pcre2` and `stdenv` on {x86_64,aarch64}-linux and `stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv` (which includes a first `pcre2` and `gnugrep`) on aarch64-darwin.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
