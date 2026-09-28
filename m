From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: add meta.identifier.cpeParts to a batch of packages
Date: Mon, 28 Sep 2026 12:27:42 +0000
Message-ID: <567827.rc4122122484@nixpkgs.nixlore.dev>
In-Reply-To: <567827.patch.46b4a7cffc79@nixpkgs.nixlore.dev>
References: <567827@nixpkgs.nixlore.dev> <567827.patch.46b4a7cffc79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567827#discussion_r4122122484
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/a2/a2ps/package.nix b/pkgs/by-name/a2/a2ps/package.nix
> @@ -55,5 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
>      license = lib.licenses.gpl3Plus;
>      maintainers = with lib.maintainers; [ bennofs ];
>      platforms = lib.platforms.unix;
> +    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "a2ps" finalAttrs.version;

```suggestion
    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "gnu" finalAttrs.version;
```
