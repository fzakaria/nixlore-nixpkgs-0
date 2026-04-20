From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snapraid: 14.2 -> 14.3
Date: Mon, 20 Apr 2026 06:01:23 +0000
Message-ID: <511511.rc3108564979@nixpkgs.nixlore.dev>
In-Reply-To: <511511.rc3107911432@nixpkgs.nixlore.dev>
References: <511511@nixpkgs.nixlore.dev> <511511.rc3107911432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511511#discussion_r3108564979
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snapraid/package.nix b/pkgs/by-name/sn/snapraid/package.nix
> @@ -35,6 +35,8 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    meta = {
>      homepage = "http://www.snapraid.it/";
> +    downloadPage = "https://github.com/amadvance/snapraid/releases";
> +    changelog = "https://github.com/amadvance/snapraid/blob/v${finalAttrs.version}/HISTORY";
>      description = "Backup program for disk arrays";
>      license = lib.licenses.gpl3;

"or later" is basically the default used by vast majority, so often it doesn't get mentioned.
