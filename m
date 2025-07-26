From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] snis-assets: switch to unofficial snapshots; update meta
Date: Sat, 26 Jul 2025 15:57:16 +0000
Message-ID: <428618.rc2233062375@nixpkgs.nixlore.dev>
In-Reply-To: <428618.patch.61204f008203@nixpkgs.nixlore.dev>
References: <428618@nixpkgs.nixlore.dev> <428618.patch.61204f008203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428618#discussion_r2233062375
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snis-assets/package.nix b/pkgs/by-name/sn/snis-assets/package.nix
> @@ -1,55 +1,48 @@
> [...]
> +      cc-by-30
> +      cc0
> +      publicDomain
> +      free
>      ];
> -    maintainers = with maintainers; [ pentane ];
> -    platforms = platforms.linux;
> +    maintainers = with lib.maintainers; [ pentane ];

Please add yourself to maintainers
