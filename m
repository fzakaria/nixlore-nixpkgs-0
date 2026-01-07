From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] charles5: 5.0 -> 5.0.3
Date: Wed, 07 Jan 2026 09:28:59 +0000
Message-ID: <477629.rc2667683451@nixpkgs.nixlore.dev>
In-Reply-To: <477629.patch.8338660aa7c0@nixpkgs.nixlore.dev>
References: <477629@nixpkgs.nixlore.dev> <477629.patch.8338660aa7c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477629#discussion_r2667683451
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/charles/default.nix b/pkgs/applications/networking/charles/default.nix
> @@ -83,21 +85,34 @@ let
> [...]
>            kashw2
> +          Misaka13514
>          ];
>          sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
>          license = lib.licenses.unfree;
>          platforms = lib.platforms.unix;
>        };
> +      passthru.updateScript = updateScript;

Please separate the updateScript logic and the package update into its own commits.
