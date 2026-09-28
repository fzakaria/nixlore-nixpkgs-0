From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] nextcloud35: init at 35.0.0
Date: Mon, 28 Sep 2026 08:53:43 +0000
Message-ID: <565152.rc4120241718@nixpkgs.nixlore.dev>
In-Reply-To: <565152.patch.a805ec0c00ac@nixpkgs.nixlore.dev>
References: <565152@nixpkgs.nixlore.dev> <565152.patch.a805ec0c00ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565152#discussion_r4120241718
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.md b/nixos/modules/services/web-apps/nextcloud.md
> @@ -5,7 +5,7 @@ self-hostable cloud platform. The server setup can be automated using
>  [services.nextcloud](#opt-services.nextcloud.enable). A
>  desktop client is packaged at `pkgs.nextcloud-client`.
>  
> -The current default by NixOS is `nextcloud34` which is also the latest
> +The current default by NixOS is `nextcloud35` which is also the latest

This is also incorrect on stable, the default is still `nextcloud33`: https://github.com/NixOS/nixpkgs/blob/cf5e76507c6e23b59f7e0ffcc7baa2a39ddd8442/nixos/modules/services/web-apps/nextcloud.nix#L1249
