From: "powerofthe69" <powerofthe69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azahar: support org.gtk.Settings.FileChooser
Date: Sat, 10 Jan 2026 12:36:15 +0000
Message-ID: <478648.rc2678621650@nixpkgs.nixlore.dev>
In-Reply-To: <478648.rc2678583412@nixpkgs.nixlore.dev>
References: <478648@nixpkgs.nixlore.dev> <478648.rc2678583412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478648#discussion_r2678621650
X-GitHub-Login: powerofthe69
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

you're right - I thought that I needed to have these in the buildInputs to be referenced in the later phase. Just tested without and we're all good.
