From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rocmPackages: 6.4.3 -> 7.0.2
Date: Sun, 04 Jan 2026 14:33:44 +0000
Message-ID: <469378.rc2659707681@nixpkgs.nixlore.dev>
In-Reply-To: <469378.patch.c23f22dd5b96@nixpkgs.nixlore.dev>
References: <469378@nixpkgs.nixlore.dev> <469378.patch.c23f22dd5b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469378#discussion_r2659707681
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
> @@ -125,6 +125,8 @@ stdenv'.mkDerivation (finalAttrs: {
>      hash = "sha256-fNnQRfGfNc7rbk8npkcYtoAqRjJc6MaV4mqtSJxd0EM=";
>    };
>  
> +  patches = lib.optional hipSupport ./hiprt-3-compat.patch;

I know the upstream ref is in the commit msg, but could you also add it as a comment here please?
