From: "ritishDas" <ritishDas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaak: add gsettings-desktop-schemas and dconf
Date: Tue, 02 Jun 2026 07:47:34 +0000
Message-ID: <526660.rc3339519383@nixpkgs.nixlore.dev>
In-Reply-To: <526660.rc3332708536@nixpkgs.nixlore.dev>
References: <526660@nixpkgs.nixlore.dev> <526660.rc3332708536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526660#discussion_r3339519383
X-GitHub-Login: ritishDas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaak/package.nix b/pkgs/by-name/ya/yaak/package.nix
> @@ -74,6 +76,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      librsvg
>      gdk-pixbuf
>      adwaita-icon-theme
> +    gsettings-desktop-schemas
> +    dconf
>    ]
>    ++ lib.optionals stdenv.hostPlatform.isLinux [

i have moved it to isLinux block
