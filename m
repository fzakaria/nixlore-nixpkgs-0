From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tonearm: add auto-update script
Date: Mon, 18 May 2026 15:58:27 +0000
Message-ID: <518936.rc3260300442@nixpkgs.nixlore.dev>
In-Reply-To: <518936.patch.de3c59ca011a@nixpkgs.nixlore.dev>
References: <518936@nixpkgs.nixlore.dev> <518936.patch.de3c59ca011a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518936#discussion_r3260300442
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tonearm/package.nix b/pkgs/by-name/to/tonearm/package.nix
> @@ -116,5 +118,8 @@ buildGo126Module (finalAttrs: {
>        nilathedragon
>      ];
>      mainProgram = "tonearm";
> +    platforms = lib.platforms.unix;
>    };
> +
> +  passthru.updateScript = nix-update-script { };

The ordering is passthru and then meta.
