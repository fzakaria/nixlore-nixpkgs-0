From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: llvm.dev
Date: Tue, 28 Oct 2025 07:53:36 +0000
Message-ID: <456247.c3455049043@nixpkgs.nixlore.dev>
In-Reply-To: <456247@nixpkgs.nixlore.dev>
References: <456247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456247#issuecomment-3455049043
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree it would be good to solve this as far upstream as possible.

In this case it might be a matter of not passing this parameter at https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/llvm/common/llvm/default.nix#L413 but closer to where `lit` is actually invoked. I'm not familiar with how this all hangs together, though.

(I double-checked that this is indeed where this `set(LLVM_LIT_ARGS` is coming from)
