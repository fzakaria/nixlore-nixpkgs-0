From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: stdenv on riscv64-linux
Date: Wed, 04 Mar 2026 15:55:42 +0000
Message-ID: <460825.c3998453058@nixpkgs.nixlore.dev>
In-Reply-To: <460825@nixpkgs.nixlore.dev>
References: <460825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460825#issuecomment-3998453058
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm hitting a related failure on nixos-unstable (emulated riscv64-linux via QEMU binfmt on x86_64). Same bootstrap tools derivation.

That sounds like a completely different issue.

> Is it possible to root the toolchain in the minimal bootstrap?

Yes but that wouldn't fix the issue I found.
