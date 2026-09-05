From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yeswiki: set license
Date: Sat, 05 Sep 2026 17:51:53 +0000
Message-ID: <517231.rc3941516636@nixpkgs.nixlore.dev>
In-Reply-To: <517231.patch.4a09e0766b83@nixpkgs.nixlore.dev>
References: <517231@nixpkgs.nixlore.dev> <517231.patch.4a09e0766b83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517231#discussion_r3941516636
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ye/yeswiki/package.nix b/pkgs/by-name/ye/yeswiki/package.nix
> @@ -25,4 +26,8 @@ stdenv.mkDerivation {
>      cp -R . $out/
>      runHook postInstall
>    '';
> +
> +  meta = {
> +    license = lib.licenses.agpl3Only;

```suggestion
    license = lib.licenses.agpl3Plus;
```
https://github.com/YesWiki/yeswiki/blob/doryphore-dev/composer.json
