From: "aleclearmind" <aleclearmind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add ProjT Launcher
Date: Wed, 19 Nov 2025 18:21:43 +0000
Message-ID: <463237.rc2543107152@nixpkgs.nixlore.dev>
In-Reply-To: <463237.rc2542993313@nixpkgs.nixlore.dev>
References: <463237@nixpkgs.nixlore.dev> <463237.rc2542993313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463237#discussion_r2543107152
X-GitHub-Login: aleclearmind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix b/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +  #   # https://github.com/PrismLauncher/PrismLauncher/pull/3622
> +  #   # https://github.com/NixOS/nixpkgs/issues/400119
> +  #   (fetchpatch2 {
> +  #     name = "fix-qt6.9-compatibility.patch";
> +  #     url = "https://github.com/Project-Tick/ProjT-Launcher/commit/8bb9b168fb996df9209e1e34be854235eda3d42a.diff";
> +  #     hash = "sha256-WYG+NTORxjrbfn9u8rRTlO6qdJ3Wa5V3r67jSfY2D8w=";
> +  #   })
> +  # ];

Not fixed. Please don't mark as fixed comments if you did not solve them.
