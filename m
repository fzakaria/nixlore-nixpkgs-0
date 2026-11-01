From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qt6Packages: avoid using kdePackages
Date: Sun, 01 Nov 2026 12:21:53 +0000
Message-ID: <528151.rc4435555090@nixpkgs.nixlore.dev>
In-Reply-To: <528151.patch.e93cabdf20d7@nixpkgs.nixlore.dev>
References: <528151@nixpkgs.nixlore.dev> <528151.patch.e93cabdf20d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528151#discussion_r4435555090
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/misc/kquickimageeditor/default.nix b/pkgs/kde/misc/kquickimageeditor/default.nix
> @@ -42,6 +38,8 @@ stdenv.mkDerivation rec {
>    ];
>    dontWrapQtApps = true;
>  
> +  # Project doesn't exist in ../../generated/licenses.json so we write it

This will be generated if you run `maintainers/scripts/kde/collect-licenses.py`.
