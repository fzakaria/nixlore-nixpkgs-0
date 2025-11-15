From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kikoplay: 1.0.3 -> 2.0.0
Date: Sat, 15 Nov 2025 11:06:09 +0000
Message-ID: <452830.rc2529800489@nixpkgs.nixlore.dev>
In-Reply-To: <452830.patch.12957e2a4ef4@nixpkgs.nixlore.dev>
References: <452830@nixpkgs.nixlore.dev> <452830.patch.12957e2a4ef4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452830#discussion_r2529800489
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kikoplay/package.nix b/pkgs/by-name/ki/kikoplay/package.nix
> @@ -3,95 +3,113 @@
> [...]
>    mpv,
>    lua5_3_compat,
> +  onnxruntime,
>  }:
>  let
> -  qhttpengine = callPackage ./qhttpengine.nix { };
> +  ela-widget-tools = callPackage ./ela-widget-tools.nix { };
> +  qtwebapp = callPackage ./qtwebapp.nix { };

These should be added as new packages directly and not be vendored in the kikoplay directory
