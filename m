From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discordo: fix license
Date: Wed, 19 Nov 2025 02:15:08 +0000
Message-ID: <462958.rc2540233328@nixpkgs.nixlore.dev>
In-Reply-To: <462958.patch.a09c62482f9e@nixpkgs.nixlore.dev>
References: <462958@nixpkgs.nixlore.dev> <462958.patch.a09c62482f9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462958#discussion_r2540233328
X-GitHub-Login: Aleksanaa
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

Ask upstream if they accept any later versions
