From: "skaphi" <skaphi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtklib-ex: init at 2.5.0
Date: Tue, 19 Aug 2025 13:45:27 +0000
Message-ID: <434823.rc2285327771@nixpkgs.nixlore.dev>
In-Reply-To: <434823.rc2285078678@nixpkgs.nixlore.dev>
References: <434823@nixpkgs.nixlore.dev> <434823.rc2285078678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434823#discussion_r2285327771
X-GitHub-Login: skaphi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtklib-explorer/package.nix b/pkgs/by-name/rt/rtklib-explorer/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  ];
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "RTKLIB explorer";

Good points. I looked at some of the other distro packages. Fedora and OpenWRT still packages the original rtklib and the AUR has a mix of the old and rtklibexplorer. The AUR called them just rtklib-qt,  but it is quite messy. I personally would say that it would be good to indicate in the package name that it is not the original rtklib. But I do not know the normal convention for other forks in nixpkgs. Looks like the author of rtklib-explorer renamed it to RTKLIB-EX in the last release https://github.com/rtklibexplorer/RTKLIB/releases/tag/v2.5.0 so I suggest maybe "rtklib-ex"? But I am fine with the other alternatives as well.
