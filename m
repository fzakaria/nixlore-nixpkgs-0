From: "StrangeGirlMurph" <StrangeGirlMurph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mapillary_tools, mapillary-desktop-uploader: init
Date: Wed, 18 Mar 2026 09:15:16 +0000
Message-ID: <500152.rc2951974457@nixpkgs.nixlore.dev>
In-Reply-To: <500152.rc2950395650@nixpkgs.nixlore.dev>
References: <500152@nixpkgs.nixlore.dev> <500152.rc2950395650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500152#discussion_r2951974457
X-GitHub-Login: StrangeGirlMurph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mapillary_tools/package.nix b/pkgs/by-name/ma/mapillary_tools/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Command line tool for processing and uploading Mapillary imagery";
> +    homepage = "https://github.com/mapillary/mapillary_tools";
> +    downloadPage = "https://github.com/mapillary/mapillary_tools/releases/";
> +    license = lib.licenses.bsd3;

Oh right. Thanks
