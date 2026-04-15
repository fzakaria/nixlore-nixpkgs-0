From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytanque: init at 0.2.1
Date: Wed, 15 Apr 2026 08:50:06 +0000
Message-ID: <510223.rc3085196214@nixpkgs.nixlore.dev>
In-Reply-To: <510223.patch.ccab07fb6f80@nixpkgs.nixlore.dev>
References: <510223@nixpkgs.nixlore.dev> <510223.patch.ccab07fb6f80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510223#discussion_r3085196214
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytanque/default.nix b/pkgs/development/python-modules/pytanque/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  # build-system
> +  setuptools,
> +
> +  # dependencies
> +  typing-extensions,
> +}:
> +
> +buildPythonPackage rec {

Lets use `finalAttrs` nixpkgs pattern instead of `rec` to avoid its drawbacks!
- #315337
