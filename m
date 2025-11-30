From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.keeper-pam-webrtc-rs: init at 1.1.6
Date: Sun, 30 Nov 2025 05:29:59 +0000
Message-ID: <460390.rc2573391625@nixpkgs.nixlore.dev>
In-Reply-To: <460390.r3520997549@nixpkgs.nixlore.dev>
References: <460390@nixpkgs.nixlore.dev> <460390.r3520997549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460390#discussion_r2573391625
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keeper_secrets_manager_core/default.nix b/pkgs/development/python-modules/keeper_secrets_manager_core/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "keeper_secrets_manager_core";
> +  version = "17.0.0";
> +  pyproject = true;
> +
> +  src = fetchPypi {

fetchFromGitHub (+ sourceRoot) is preferred
