From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: coreutils
Date: Wed, 08 Apr 2026 19:57:17 +0000
Message-ID: <495290.c4209206855@nixpkgs.nixlore.dev>
In-Reply-To: <495290@nixpkgs.nixlore.dev>
References: <495290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495290#issuecomment-4209206855
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/495290#issuecomment-3977746921
> Have you tried just building again (maybe a couple of times)? Limiting `--max-jobs` and `--cores` to 1, just for coreutils, could be worth trying too.

This works for me when building `coreutils-9.8` on `nixos-25.11` with `-march=`.
