From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jupyterLib: init
Date: Sat, 13 Sep 2025 16:24:12 +0000
Message-ID: <440940.c3288595458@nixpkgs.nixlore.dev>
In-Reply-To: <440940@nixpkgs.nixlore.dev>
References: <440940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440940#issuecomment-3288595458
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can this function live alongside the kernels and be imported as a relative path? 

do you mean in pkgs/applications/editors/jupyter/kernel.nix ?  so it would be called like jupyter-kernel.mkKernelDefinition ?
I dont mind moving the code over there. 
I liked the notion of "library" which seemed more established in nixpkgs than `jupyter-kernel` but for one function it might not be worth introducing jupyterLib. In vim, there is also the pattern `vimUtils`, e.g., `jupyterUtils`.

> I think we discussed moving all the kernels into a single place at one point

Can you detail this ? A lot seem to be already in pkgs/applications/editors/jupyter-kernels.

I dont believe adding new collections of functions (aka "lib") to all-packages.nix is an issue. It's frowned upon for packages but even then it's not an outright interdiction.
