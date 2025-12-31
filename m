From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.libnvvm: broken - but existits in nvcc
Date: Wed, 31 Dec 2025 00:25:25 +0000
Message-ID: <472439.c3700915740@nixpkgs.nixlore.dev>
In-Reply-To: <472439@nixpkgs.nixlore.dev>
References: <472439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472439#issuecomment-3700915740
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But `cudaPackages.libnvvm` is not "marked as broken". Its `meta.platforms` is empty which might be a consequence of the redist files content...

One my system I get the following output from the repl:
```repl
nix-repl> pkgs.cudaPackages_12.libnvvm.meta.badPlatforms
[ "x86_64-linux" ]

nix-repl> pkgs.unstable.cudaPackages_12.libnvvm.meta.badPlatforms
[ "x86_64-linux" ]
```
`pkgs.unstable` is just an overlay for packages from the unstable branch.
