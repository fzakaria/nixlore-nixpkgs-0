From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xla: add aarch64-darwin support
Date: Fri, 27 Feb 2026 00:06:23 +0000
Message-ID: <492814.c3969959662@nixpkgs.nixlore.dev>
In-Reply-To: <492814@nixpkgs.nixlore.dev>
References: <492814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492814#issuecomment-3969959662
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ahh bummer. i'm not seeing anything obvious sticking out. would you mind sending me a copy of your deps output again?
> 
> ```
> sed -i 's/sha256-pntnj6NIADLnZ2yga7s6fE1BPkb23zZBBRs+HWiuf6o=/sha256-xaPgiab+EpPlh6qXF0aHaHO0wa42E5zFOE4jwakr1R8=/' pkgs/by-name/xl/xla/package.nix && cp "$(nix-build -A xla.deps --no-out-link)" ./xla-deps-gaetan.tar.gz && git checkout pkgs/by-name/xl/xla/package.nix && echo "Created xla-deps-gaetan.tar.gz"
> ```

Sure!
Here it is: https://filesender.renater.fr/?s=download&token=af8e864b-c495-4f71-a795-86a134750394
