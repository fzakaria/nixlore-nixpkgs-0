From: "FelixLusseau" <FelixLusseau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eas-cli: 16.28.0 -> 16.31.0
Date: Sun, 01 Feb 2026 14:24:35 +0000
Message-ID: <485247.rc2751299249@nixpkgs.nixlore.dev>
In-Reply-To: <485247.patch.eab2d19fc174@nixpkgs.nixlore.dev>
References: <485247@nixpkgs.nixlore.dev> <485247.patch.eab2d19fc174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485247#discussion_r2751299249
X-GitHub-Login: FelixLusseau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/eas-cli/package.nix b/pkgs/by-name/ea/eas-cli/package.nix
> @@ -10,18 +10,18 @@
>  }:
>  stdenvNoCC.mkDerivation (finalAttrs: {
>    pname = "eas-cli";
> -  version = "16.28.0";
> +  version = "16.31.0";

Hi
16.31.0 is just a tag, not a release. The release 16.32.0 was published 3 days after. Could you try to bump to 16.32.0 instead ?
