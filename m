From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fbida: 2.14->2.15
Date: Wed, 17 Jun 2026 12:37:52 +0000
Message-ID: <530373.rc3428143194@nixpkgs.nixlore.dev>
In-Reply-To: <530373.rc3398113852@nixpkgs.nixlore.dev>
References: <530373@nixpkgs.nixlore.dev> <530373.rc3398113852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530373#discussion_r3428143194
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fb/fbida/package.nix b/pkgs/by-name/fb/fbida/package.nix
> @@ -1,88 +1,87 @@
> [...]
>  
> +  makeFlags = [
> +    "HOST=nix"
> +  ];
> +
>    meta = {
>      description = "Image viewing and manipulation programs including fbi, fbgs, ida, exiftran and thumbnail.cgi";
>      homepage = "https://www.kraxel.org/blog/linux/fbida/";

Yes, I think it would make more sense.
