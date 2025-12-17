From: "shunueda" <shunueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homerow: init at 1.5.3
Date: Wed, 17 Dec 2025 14:43:46 +0000
Message-ID: <470905.rc2627347299@nixpkgs.nixlore.dev>
In-Reply-To: <470905.rc2625757331@nixpkgs.nixlore.dev>
References: <470905@nixpkgs.nixlore.dev> <470905.rc2625757331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470905#discussion_r2627347299
X-GitHub-Login: shunueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/homerow/package.nix b/pkgs/by-name/ho/homerow/package.nix
> @@ -0,0 +1,40 @@
> +{
> +  lib,
> +  fetchzip,
> +  stdenvNoCC,
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "Homerow";

Missed that. Thanks
