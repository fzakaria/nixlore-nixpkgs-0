From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nix-store-2.33pre20251107_479b6b73
Date: Sat, 06 Dec 2025 09:13:06 +0000
Message-ID: <468358.c3619794708@nixpkgs.nixlore.dev>
In-Reply-To: <468358@nixpkgs.nixlore.dev>
References: <468358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468358#issuecomment-3619794708
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### Can Hydra reproduce this build failure?
> 
> Hydra doesn’t try to build the package.

No, `nixVersions.git` builds fine on hydra. https://hydra.nixos.org/build/315367212
I also built it fine on `master` (f2d9651e6b3cd897157c3102ec10ad31001756a2).

Might need #468205 to reach your branch.
