From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.keeper-pam-webrtc-rs: init at 1.1.6
Date: Sun, 30 Nov 2025 18:55:27 +0000
Message-ID: <460390.rc2574540280@nixpkgs.nixlore.dev>
In-Reply-To: <460390.rc2573397625@nixpkgs.nixlore.dev>
References: <460390@nixpkgs.nixlore.dev> <460390.rc2573397625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460390#discussion_r2574540280
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keeper-pam-webrtc-rs/default.nix b/pkgs/development/python-modules/keeper-pam-webrtc-rs/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "keeper_pam_webrtc_rs";
> +  version = "1.1.6";
> +  pyproject = true;
> +
> +  src = fetchPypi {

related: https://github.com/Keeper-Security/Commander/issues/1553
