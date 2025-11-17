From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tts-mod-vault: fix desktopItem naming
Date: Mon, 17 Nov 2025 13:34:17 +0000
Message-ID: <462354.rc2534097938@nixpkgs.nixlore.dev>
In-Reply-To: <462354.patch.df3dd36053eb@nixpkgs.nixlore.dev>
References: <462354@nixpkgs.nixlore.dev> <462354.patch.df3dd36053eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462354#discussion_r2534097938
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tts-mod-vault/package.nix b/pkgs/by-name/tt/tts-mod-vault/package.nix
> @@ -33,15 +33,15 @@ flutter329.buildFlutterApplication rec {
> [...]
> -    install -m 444 -D assets/icon/tts_mod_vault_icon.png $out/share/icons/hicolor/1024x1024/apps/tts-mod-vault.png
> +    install -m 444 -D assets/icon/tts_mod_vault_icon.png $out/share/icons/hicolor/1024x1024/apps/tts_mod_vault.png
>    '';
>  
>    meta = {
>      description = "Download and backup assets for your Tabletop Simulator mods";
> -    homepage = "https://github.com/markomijic/TTS-Mod-Vault";
> +    homepage = "https://github.com/markomijic/tts_mod_vault";

This link is wrong
