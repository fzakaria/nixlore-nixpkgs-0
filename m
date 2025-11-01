From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quick-webapps: 1.0.2 -> 2.0.1
Date: Sat, 01 Nov 2025 15:57:17 +0000
Message-ID: <457561.rc2483775911@nixpkgs.nixlore.dev>
In-Reply-To: <457561.patch.70d1b1ea9998@nixpkgs.nixlore.dev>
References: <457561@nixpkgs.nixlore.dev> <457561.patch.70d1b1ea9998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457561#discussion_r2483775911
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quick-webapps/package.nix b/pkgs/by-name/qu/quick-webapps/package.nix
> @@ -35,8 +35,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    ];
>  
>    buildInputs = [
> -    libxkbcommon
> +    glib
> +    gtk3
>      openssl
> +    (lib.getDev webkitgtk_4_1)

is getDev necessary?
