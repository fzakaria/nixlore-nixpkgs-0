From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/development/compilers/llvm: use makeScopeWithSplicing
Date: Thu, 23 Oct 2025 15:15:56 +0000
Message-ID: <445668.r3370180453@nixpkgs.nixlore.dev>
In-Reply-To: <445668@nixpkgs.nixlore.dev>
References: <445668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445668#pullrequestreview-3370180453
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for picking this up, and for @RossComputerGuy for the original PR. I am very glad to see rebuilds down to zero and that exposing all the ways in which things were screwy before :)

I think there is one important change we should make around how this works with cross, and I’d like to understand what we’re going to do about `llvmPackages.override` in the Darwin `stdenv`, but this looks like a big improvement to me in general and I hope we can merge this very soon.
