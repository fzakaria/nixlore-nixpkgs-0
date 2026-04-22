From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: skip failing test on hydra
Date: Wed, 22 Apr 2026 08:44:23 +0000
Message-ID: <512137.c4294797777@nixpkgs.nixlore.dev>
In-Reply-To: <512137@nixpkgs.nixlore.dev>
References: <512137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512137#issuecomment-4294797777
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have unfortunately triggered two additional build failures:
- [ofborg x86_64-linux](https://logs.ofborg.org/?key=nixos/nixpkgs.512137&attempt_id=9c8373c3-2851-45b3-9542-57a268fe2c97) on this PR: `(signal: 11, SIGSEGV: invalid memory reference)` with `malloc(): unaligned tcache chunk detected`
- [hydra aarch64-linux](https://hydra.nixos.org/build/326614946): `(signal: 11, SIGSEGV: invalid memory reference)`

On both I have no idea what test caused that.
