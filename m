From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ansiterminal: fix licenses
Date: Thu, 08 Jan 2026 12:18:14 +0000
Message-ID: <478001.rc2672130433@nixpkgs.nixlore.dev>
In-Reply-To: <478001.rc2672046624@nixpkgs.nixlore.dev>
References: <478001@nixpkgs.nixlore.dev> <478001.rc2672046624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478001#discussion_r2672130433
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ansiterminal/default.nix b/pkgs/development/ocaml-modules/ansiterminal/default.nix
> @@ -27,7 +27,10 @@ buildDunePackage rec {
>        this part is currently work in progress).
>      '';
>      homepage = "https://github.com/Chris00/ANSITerminal";
> -    license = lib.licenses.lgpl3;
> +    license = with lib.licenses; [
> +      lgpl3

Thank you for pointing out it !
