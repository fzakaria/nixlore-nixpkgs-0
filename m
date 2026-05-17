From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vrcx: 2026.02.11 -> 2026.05.03
Date: Sun, 17 May 2026 22:19:47 +0000
Message-ID: <518196.rc3255577989@nixpkgs.nixlore.dev>
In-Reply-To: <518196.patch.727e729b2260@nixpkgs.nixlore.dev>
References: <518196@nixpkgs.nixlore.dev> <518196.patch.727e729b2260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518196#discussion_r3255577989
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vr/vrcx/package.nix b/pkgs/by-name/vr/vrcx/package.nix
> @@ -12,34 +12,34 @@
> [...]
>      copyDesktopItems
>    ];
>  
> -  preBuild = ''
> -    # Build fails at executing dart from sass-embedded
> -    rm -r node_modules/sass-embedded*
> +  postPatch = ''
> +    # V2026.05.03 seems to have an out of date lockfile

Can we patch the lockfile instead or is the diff not smaller?
