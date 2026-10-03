From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cec: init at 0.2.8, cecdaemon: init at 1.0.0-unstable-2025-11-12
Date: Sat, 03 Oct 2026 17:17:21 +0000
Message-ID: <464399.rc4174093739@nixpkgs.nixlore.dev>
In-Reply-To: <464399.patch.08c90cc46c84@nixpkgs.nixlore.dev>
References: <464399@nixpkgs.nixlore.dev> <464399.patch.08c90cc46c84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464399#discussion_r4174093739
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cec/default.nix b/pkgs/development/python-modules/cec/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  setuptools,
> +  wheel,
> +}:
> +
> +let
> +  version = "0.2.8";
> +in
> +buildPythonPackage {

buildPythonPackage now can use the finalAttrs pattern
