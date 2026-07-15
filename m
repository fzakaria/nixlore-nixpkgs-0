From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] celestia: 1.6.4 -> 1.6.4-unstable-2026-07-02
Date: Wed, 15 Jul 2026 20:36:49 +0000
Message-ID: <540555.rc3590580081@nixpkgs.nixlore.dev>
In-Reply-To: <540555.rc3585463274@nixpkgs.nixlore.dev>
References: <540555@nixpkgs.nixlore.dev> <540555.rc3585463274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540555#discussion_r3590580081
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/celestia/package.nix b/pkgs/by-name/ce/celestia/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +  ];
> +
> +  enableParallelBuilding = true;
> +
> +  qtWrapperArgs = [
> +    "--unset QT_QPA_PLATFORMTHEME"
> +    "--unset QT_STYLE_OVERRIDE"
> +  ];

that did work, but ugh, kind of unfortunate that it makes a difference, I find the other way much more legible.
