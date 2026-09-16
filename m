From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edhm-ui: fix license
Date: Wed, 16 Sep 2026 20:04:31 +0000
Message-ID: <563673.rc4030275224@nixpkgs.nixlore.dev>
In-Reply-To: <563673.patch.382d0ba5d922@nixpkgs.nixlore.dev>
References: <563673@nixpkgs.nixlore.dev> <563673.patch.382d0ba5d922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563673#discussion_r4030275224
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edhm-ui/package.nix b/pkgs/by-name/ed/edhm-ui/package.nix
> @@ -113,7 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
>      description = "HUD modification manager for Elite Dangerous";
>      homepage = "https://github.com/BlueMystical/EDHM_UI";
>      license = [
> -      lib.licenses.gpl3Only
> +      lib.licenses.gpl3Plus
>        {
>          shortName = "edhm-custom";
>          fullName = "EDHM Custom Restrictive License - Non-redistributable";

What's this?
