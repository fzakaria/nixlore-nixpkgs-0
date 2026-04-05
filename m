From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mapillary_tools, mapillary-desktop-uploader: init
Date: Sun, 05 Apr 2026 16:31:09 +0000
Message-ID: <500152.rc3037066138@nixpkgs.nixlore.dev>
In-Reply-To: <500152.patch.d75596bcecb9@nixpkgs.nixlore.dev>
References: <500152@nixpkgs.nixlore.dev> <500152.patch.d75596bcecb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500152#discussion_r3037066138
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mapillary-desktop-uploader/package.nix b/pkgs/by-name/ma/mapillary-desktop-uploader/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +}:
> +
> +let
> +  pname = "mapillary-desktop-uploader";
> +  version = "5.0.3";
> +
> +  src = fetchurl {
> +    url = "https://tools.mapillary.com/uploader/download/linux";

hash will be broken on next version bump
