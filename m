From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azahar: support org.gtk.Settings.FileChooser
Date: Sat, 10 Jan 2026 11:35:37 +0000
Message-ID: <478648.rc2678583412@nixpkgs.nixlore.dev>
In-Reply-To: <478648.patch.2dadf947f676@nixpkgs.nixlore.dev>
References: <478648@nixpkgs.nixlore.dev> <478648.patch.2dadf947f676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478648#discussion_r2678583412
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azahar/package.nix b/pkgs/by-name/az/azahar/package.nix
> @@ -101,6 +103,8 @@ stdenv.mkDerivation (finalAttrs: {
>      openssl
>      portaudio
>      robin-map
> +    gtk3
> +    gsettings-desktop-schemas

Are they actually needed in `buildInputs`? It seems to me like they are not used during building, only at runtime.
