From: "Eschguy" <Eschguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tts-mod-vault: fix desktopItem naming
Date: Mon, 17 Nov 2025 17:48:22 +0000
Message-ID: <462354.rc2535009053@nixpkgs.nixlore.dev>
In-Reply-To: <462354.rc2534097415@nixpkgs.nixlore.dev>
References: <462354@nixpkgs.nixlore.dev> <462354.rc2534097415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462354#discussion_r2535009053
X-GitHub-Login: Eschguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tts-mod-vault/package.nix b/pkgs/by-name/tt/tts-mod-vault/package.nix
> @@ -7,12 +7,12 @@
>  }:
>  
>  flutter329.buildFlutterApplication rec {
> -  pname = "tts-mod-vault";
> +  pname = "tts_mod_vault";

reverted
