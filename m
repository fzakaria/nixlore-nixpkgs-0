From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc902Binary: bump LLVM by wrapping `opt(1)`
Date: Sun, 07 Sep 2025 01:13:35 +0000
Message-ID: <440271.c3263330908@nixpkgs.nixlore.dev>
In-Reply-To: <440271@nixpkgs.nixlore.dev>
References: <440271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440271#issuecomment-3263330908
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Otherwise I’ll try to get to it tomorrow.

It’s tomorrow. Exactly as before on both Linux and Darwin for 9.4.8, so LLVM 20 works fine for this. I’d rather pursue something like https://github.com/NixOS/nixpkgs/pull/440794 than build 9.2, so from my POV this is ready to go.
