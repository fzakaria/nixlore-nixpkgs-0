From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: espeak-ng
Date: Wed, 24 Sep 2025 21:06:56 +0000
Message-ID: <445853.c3330716074@nixpkgs.nixlore.dev>
In-Reply-To: <445853@nixpkgs.nixlore.dev>
References: <445853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445853#issuecomment-3330716074
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a binary. No idea why it fails like that.

```
❯ file build/src/espeak-ng 
build/src/espeak-ng: ELF 64-bit LSB executable, ARM aarch64, version 1 (SYSV), dynamically linked, interpreter /nix/store/x35a5fq7s2m0d26b2c4mzhijqmk71axr-glibc-aarch64-unknown-linux-gnu-2.40-66/lib/ld-linux-aarch64.so.1, for GNU/Linux 3.10.0, not stripped
