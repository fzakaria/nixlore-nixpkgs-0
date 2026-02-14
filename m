From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kitsas: 5.9 -> 5.11.1, modernize
Date: Sat, 14 Feb 2026 00:28:55 +0000
Message-ID: <473836.rc2806666136@nixpkgs.nixlore.dev>
In-Reply-To: <473836.rc2806644159@nixpkgs.nixlore.dev>
References: <473836@nixpkgs.nixlore.dev> <473836.rc2806644159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473836#discussion_r2806666136
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kitsas/package.nix b/pkgs/by-name/ki/kitsas/package.nix
> @@ -62,11 +57,12 @@ stdenv.mkDerivation (finalAttrs: {
>      '';
>  
>    meta = {
> -    homepage = "https://github.com/artoh/kitupiikki";
> +    changelog = "https://github.com/artoh/kitupiikki/releases/tag/v.${finalAttrs.version}";

They used to have the dot in the version. Seems like they have dropped it now. Thanks for noticing.
