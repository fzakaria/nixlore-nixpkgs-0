From: "ingenarel" <ingenarel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discordo: fix license
Date: Wed, 19 Nov 2025 17:32:41 +0000
Message-ID: <462958.rc2542967308@nixpkgs.nixlore.dev>
In-Reply-To: <462958.rc2540233328@nixpkgs.nixlore.dev>
References: <462958@nixpkgs.nixlore.dev> <462958.rc2540233328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462958#discussion_r2542967308
X-GitHub-Login: ingenarel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/discordo/package.nix b/pkgs/by-name/di/discordo/package.nix
> @@ -50,7 +50,7 @@ buildGoModule (finalAttrs: {
>    meta = {
>      description = "Lightweight, secure, and feature-rich Discord terminal client";
>      homepage = "https://github.com/ayn2op/discordo";
> -    license = lib.licenses.mit;
> +    license = lib.licenses.gpl3Plus;

they just responded with gpl3 or later

https://github.com/user-attachments/assets/de2188ab-651a-4166-94b0-053b77248540
