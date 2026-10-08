From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-spreed-signaling: add aarch64-linux & riscv64-linux
Date: Thu, 08 Oct 2026 23:35:12 +0000
Message-ID: <571712.rc4225202637@nixpkgs.nixlore.dev>
In-Reply-To: <571712.patch.bd0789216d75@nixpkgs.nixlore.dev>
References: <571712@nixpkgs.nixlore.dev> <571712.patch.bd0789216d75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571712#discussion_r4225202637
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nextcloud-spreed-signaling/package.nix b/pkgs/by-name/ne/nextcloud-spreed-signaling/package.nix
> @@ -32,6 +32,10 @@ buildGoModule (finalAttrs: {
>      maintainers = with lib.maintainers; [
>        hensoko
>      ];
> -    platforms = [ "x86_64-linux" ];
> +    platforms = [

We can leave this unset, which defaults all go platforms.
