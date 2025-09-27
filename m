From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] equicord: darwin support
Date: Sat, 27 Sep 2025 00:34:58 +0000
Message-ID: <446454.rc2383717873@nixpkgs.nixlore.dev>
In-Reply-To: <446454.patch.84475bd18469@nixpkgs.nixlore.dev>
References: <446454@nixpkgs.nixlore.dev> <446454.patch.84475bd18469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446454#discussion_r2383717873
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eq/equicord/package.nix b/pkgs/by-name/eq/equicord/package.nix
> @@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
>      description = "Other cutest Discord client mod";
>      homepage = "https://github.com/Equicord/Equicord";
>      license = lib.licenses.gpl3Only;
> -    platforms = lib.platforms.linux;
> +    platforms = lib.platforms.all;

```suggestion
    platforms = lib.platforms.unix;
```
darwin+linux is unix, not all.
