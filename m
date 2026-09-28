From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcre2: 10.48 -> 10.49
Date: Mon, 28 Sep 2026 18:28:34 +0000
Message-ID: <567967.r5342984425@nixpkgs.nixlore.dev>
In-Reply-To: <567967@nixpkgs.nixlore.dev>
References: <567967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567967#pullrequestreview-5342984425
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

fixes GHSA-r9hj-j2rw-4q3m.

the actual diff is utterly tiny and seems completely unobjectionable; i don't see a world in which this could cause breakage in downstream packages. built `pcre2` and `stdenv` on {x86_64,aarch64}-linux, and the first `pcre2` and `gnugrep` low within stdenv on aarch64-darwin.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
