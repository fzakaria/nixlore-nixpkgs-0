From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: librewolf-unwrapped
Date: Sun, 19 Oct 2025 05:32:41 +0000
Message-ID: <453069.c3419231345@nixpkgs.nixlore.dev>
In-Reply-To: <453069@nixpkgs.nixlore.dev>
References: <453069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453069#issuecomment-3419231345
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> /nix/store/8hszr0d18dbsqmg12lbpqa4fi19l0shq-llvm-binutils-wrapper-21.1.1/bin/ld.lld: line 273: 74273 Killed

Probably your machine is OOMing and killed the build. And you normally wouldn't build librewolf locally, unless you're overriding it or using `cudaSupport` or such. Either way, it's not a nixpkgs bug, since hydra built it fine.
