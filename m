From: "Garmelon" <Garmelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elan: use bundled clang and ld.lld
Date: Wed, 07 Jan 2026 13:07:52 +0000
Message-ID: <457058.c3718786402@nixpkgs.nixlore.dev>
In-Reply-To: <457058@nixpkgs.nixlore.dev>
References: <457058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457058#issuecomment-3718786402
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you explain what the patched Clang and LLD do differently to upstream – is there any way we could use the Nixpkgs LLVM packaging instead? Otherwise, I would suggest looking at `wrapCCWith` and `wrapBintoolsWith`.

As far as I understand, `wrapCCWith` and `wrapBintoolsWith` lets me use custom compiler versions at compile-time, whereas elan (like rustup) needs to download and patch the binaries at run-time, i.e. when the user executes the `elan` command in their terminal.

If there's some proper way of patching binaries at *runtime* that doesn't involve hackily accessing and using the patch scripts, I'd be interested. Sorry if your suggestion is exactly that and I misunderstood.

@emilazy @collares
