From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] flightgear: flightgear: 2024.1.5 -> 2024.1.6-rc1; modernization
Date: Mon, 25 May 2026 20:44:00 +0000
Message-ID: <522052.rc3299889062@nixpkgs.nixlore.dev>
In-Reply-To: <522052.patch.91583234636b@nixpkgs.nixlore.dev>
References: <522052@nixpkgs.nixlore.dev> <522052.patch.91583234636b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522052#discussion_r3299889062
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simgear/package.nix b/pkgs/by-name/si/simgear/package.nix
> @@ -74,6 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
>    meta = {
>      description = "Simulation construction toolkit";
>      homepage = "https://wiki.flightgear.org/SimGear";
> +    changelog = "https://wiki.flightgear.org/SimGear_CHANGELOG";

this leads to an empty page
