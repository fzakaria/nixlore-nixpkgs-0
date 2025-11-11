From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multiviewer-for-f1: 2.1.0 -> 2.3.0
Date: Tue, 11 Nov 2025 23:25:11 +0000
Message-ID: <460768.rc2516138210@nixpkgs.nixlore.dev>
In-Reply-To: <460768.patch.f6b2e840627d@nixpkgs.nixlore.dev>
References: <460768@nixpkgs.nixlore.dev> <460768.patch.f6b2e840627d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460768#discussion_r2516138210
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multiviewer-for-f1/package.nix b/pkgs/by-name/mu/multiviewer-for-f1/package.nix
> @@ -25,15 +25,15 @@
>    writeScript,
>  }:
>  let
> -  id = "289869947";
> +  id = "305607196";
>  in
>  stdenvNoCC.mkDerivation rec {

It would be good to move this to `finalAttrs`: https://github.com/NixOS/nixpkgs/issues/315337
