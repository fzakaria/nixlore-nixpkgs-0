From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca-slicer: add nanum font dependency
Date: Mon, 27 Apr 2026 00:27:11 +0000
Message-ID: <500649.rc3144416705@nixpkgs.nixlore.dev>
In-Reply-To: <500649.patch.2a346f581dd3@nixpkgs.nixlore.dev>
References: <500649@nixpkgs.nixlore.dev> <500649.patch.2a346f581dd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500649#discussion_r3144416705
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
> @@ -218,6 +226,7 @@ stdenv.mkDerivation (finalAttrs: {
>          ]
>        }"
>        --set WEBKIT_DISABLE_COMPOSITING_MODE 1
> +      --set FONTCONFIG_FILE "${fontsConf}"

Would this prevent discovery and usage of other fonts in the system? (Not sure whether it has functionality that requires system fonts.)
