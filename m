From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freelens: v1.5.3
Date: Thu, 18 Sep 2025 16:21:01 +0000
Message-ID: <444011.rc2360148374@nixpkgs.nixlore.dev>
In-Reply-To: <444011.patch.5358374d1cea@nixpkgs.nixlore.dev>
References: <444011@nixpkgs.nixlore.dev> <444011.patch.5358374d1cea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444011#discussion_r2360148374
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freelens/package.nix b/pkgs/by-name/fr/freelens/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  lib,
> +}:
> +let
> +  pname = "freelens";
> +  version = "1.5.3";
> +
> +  src = fetchurl {
> +    url = "https://github.com/freelensapp/freelens/releases/download/v${version}/Freelens-${version}-linux-amd64.AppImage";

if it's FOS, why not build from source? for FOS, building is more appreciated than rewrapping appimages (unless the build is heavy and you want to present a faster-building alternative)
