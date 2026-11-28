From: "ImSapphire" <ImSapphire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alcom: enable darwin build
Date: Sat, 28 Nov 2026 23:23:44 +0000
Message-ID: <579048.rc4729223228@nixpkgs.nixlore.dev>
In-Reply-To: <579048.rc4395762747@nixpkgs.nixlore.dev>
References: <579048@nixpkgs.nixlore.dev> <579048.rc4395762747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579048#discussion_r4729223228
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alcom/package.nix b/pkgs/by-name/al/alcom/package.nix
> @@ -32,10 +32,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    nativeBuildInputs = [
>      cargo-about
>      cargo-tauri.hook
> +    makeBinaryWrapper

I think I'll just merge it, since it was there before anyway, we can clean up later and this has been sitting here for a while
