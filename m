From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elogind: fix license
Date: Mon, 12 Oct 2026 19:01:13 +0000
Message-ID: <573311.rc4251415789@nixpkgs.nixlore.dev>
In-Reply-To: <573311.patch.827b289ba5db@nixpkgs.nixlore.dev>
References: <573311@nixpkgs.nixlore.dev> <573311.patch.827b289ba5db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573311#discussion_r4251415789
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elogind/package.nix b/pkgs/by-name/el/elogind/package.nix
> @@ -135,7 +135,13 @@ stdenv.mkDerivation (finalAttrs: {
>      homepage = "https://github.com/elogind/elogind";
>      description = "systemd project's 'logind', extracted to a standalone package";
>      platforms = lib.platforms.linux; # probably more
> -    license = lib.licenses.lgpl21Plus;
> +    license =
> +      with lib.licenses;
> +      AND [

```suggestion
      [
```
