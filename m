From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ratpoison: 1.4.9 -> 1.4.10-beta
Date: Thu, 02 Jul 2026 10:22:10 +0000
Message-ID: <517628.rc3512280945@nixpkgs.nixlore.dev>
In-Reply-To: <517628.patch.cb86f17e19c0@nixpkgs.nixlore.dev>
References: <517628@nixpkgs.nixlore.dev> <517628.patch.cb86f17e19c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517628#discussion_r3512280945
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ratpoison/package.nix b/pkgs/by-name/ra/ratpoison/package.nix
> @@ -89,7 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
>      '';
>      license = lib.licenses.gpl2Plus;
>      mainProgram = "ratpoison";
> -    maintainers = [ ];
> -    inherit (libx11.meta) platforms;
> +    maintainers = with lib.maintainers; [ danrobi11 ];
> +    inherit (libX11.meta) platforms;

```suggestion
    inherit (libx11.meta) platforms;
```
nixpkgs calls this library libx11
