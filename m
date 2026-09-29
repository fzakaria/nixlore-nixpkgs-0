From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] macaulay2: various cleanups
Date: Tue, 29 Sep 2026 19:09:54 +0000
Message-ID: <568020.rc4137306574@nixpkgs.nixlore.dev>
In-Reply-To: <568020.patch.ff1bb8b978b0@nixpkgs.nixlore.dev>
References: <568020@nixpkgs.nixlore.dev> <568020.patch.ff1bb8b978b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568020#discussion_r4137306574
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
> @@ -286,6 +285,7 @@ stdenv.mkDerivation (finalAttrs: {
>        decomposition of ideals, integral closure of rings, and more.
>      '';
>      homepage = "https://macaulay2.com/";
> +    changelog = "https://macaulay2.com/doc/Macaulay2/share/doc/Macaulay2/Macaulay2Doc/html/_changes_cm_sp${finalAttrs.version}.html";
>      license = lib.licenses.gpl3Only;

```suggestion
    license = lib.licenses.gpl2Plus;
```
