From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mariokart64recomp: init at 0.9.1-unstable-2025-10-02
Date: Wed, 23 Jul 2025 05:55:16 +0000
Message-ID: <427596.rc2224453752@nixpkgs.nixlore.dev>
In-Reply-To: <427596.patch.d7211cd63280@nixpkgs.nixlore.dev>
References: <427596@nixpkgs.nixlore.dev> <427596.patch.d7211cd63280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427596#discussion_r2224453752
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n6/n64recomp/package.nix b/pkgs/by-name/n6/n64recomp/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +      # reverse engineering
> +      unfree
> +    ];
> +    maintainers = with lib.maintainers; [ qubitnano ];
> +    mainProgram = "N64Recomp";
> +    platforms = lib.platforms.linux;
> +    hydraPlatforms = [ ];

```suggestion

```
