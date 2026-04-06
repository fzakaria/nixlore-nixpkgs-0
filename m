From: "StrangeGirlMurph" <StrangeGirlMurph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mapillary_tools, mapillary-desktop-uploader: init
Date: Mon, 06 Apr 2026 13:01:44 +0000
Message-ID: <500152.rc3039561033@nixpkgs.nixlore.dev>
In-Reply-To: <500152.rc3037066138@nixpkgs.nixlore.dev>
References: <500152@nixpkgs.nixlore.dev> <500152.rc3037066138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500152#discussion_r3039561033
X-GitHub-Login: StrangeGirlMurph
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

Thanks! How about now?
