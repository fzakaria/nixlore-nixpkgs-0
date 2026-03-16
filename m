From: "vimlinuz" <vimlinuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Cups printer driver for Fuji Xerox DocuPrint C525 A-AP
Date: Mon, 16 Mar 2026 19:36:48 +0000
Message-ID: <499897.rc2942499111@nixpkgs.nixlore.dev>
In-Reply-To: <499897.patch.b9e2672fdbf0@nixpkgs.nixlore.dev>
References: <499897@nixpkgs.nixlore.dev> <499897.patch.b9e2672fdbf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499897#discussion_r2942499111
X-GitHub-Login: vimlinuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-fuji-xerox-c525-a/package.nix b/pkgs/by-name/cu/cups-fuji-xerox-c525-a/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  '';
> +
> +  meta = with pkgs.lib; {
> +    description = "Fuji Xerox DocuPrint C525 A-AP CUPS driver, also work with Dell 1320c and Xerox Phaser 6125N";
> +    homepage = "https://archive.org/details/fuji-xerox-docuprint-c525-a-ap_1.0-2_i386";
> +    license = licenses.unfree; # Proprietary binary driver
> +    platforms = platforms.linux;
> +    maintainers = [ Isomorph70 ];

you were assigning maintainers to be `Isomorph70` which doesn't exists in maintainer list
