From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various: use stdenv.mkDerivation instead of qt5.mkDerivation
Date: Fri, 30 Jan 2026 12:12:28 +0000
Message-ID: <483875.rc2745983696@nixpkgs.nixlore.dev>
In-Reply-To: <483875.patch.6c99841ac165@nixpkgs.nixlore.dev>
References: <483875@nixpkgs.nixlore.dev> <483875.patch.6c99841ac165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483875#discussion_r2745983696
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
> @@ -66,7 +67,8 @@ mkDerivation rec {
>    ]
>    ++ lib.optionals enablePsiMedia [
>      pkg-config
> -  ];
> +  ]
> +  ++ [ wrapQtAppsHook ];

Nit: this can be merged with the first list
(Please mark this is as resolved if you don't want to deal with this)
