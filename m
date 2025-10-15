From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davix: 0.8.7 -> 0.8.10
Date: Wed, 15 Oct 2025 14:05:48 +0000
Message-ID: <450957.rc2432706888@nixpkgs.nixlore.dev>
In-Reply-To: <450957.rc2425182617@nixpkgs.nixlore.dev>
References: <450957@nixpkgs.nixlore.dev> <450957.rc2425182617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450957#discussion_r2432706888
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gf/gfal2/package.nix b/pkgs/by-name/gf/gfal2/package.nix
> @@ -123,7 +123,8 @@ stdenv.mkDerivation (finalAttrs: {
>      ]
>      ++ lib.optionals finalAttrs.passthru.enablePluginStatus.xrootd [
>        "-DXROOTD_INCLUDE_DIR=${xrootd.dev}/include/xrootd"
> -    ];
> +    ]
> +    ++ [ "-DCMAKE_POLICY_VERSION_MINIMUM=3.5" ];

And it recommends 3.10 instead of 3.5
