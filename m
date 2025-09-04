From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.ament-lint-jazzy: init at 0.17.3-1
Date: Thu, 04 Sep 2025 08:29:37 +0000
Message-ID: <439986.rc2321267577@nixpkgs.nixlore.dev>
In-Reply-To: <439986.rc2320323488@nixpkgs.nixlore.dev>
References: <439986@nixpkgs.nixlore.dev> <439986.rc2320323488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439986#discussion_r2321267577
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ament-lint-jazzy/default.nix b/pkgs/development/python-modules/ament-lint-jazzy/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  # build-system
> +  setuptools,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "ament-lint-jazzy";

that's not a good idea, because `ament_lint` is ros distribution specific. the jazzy version wouldn't work with humble ros for example. Iwould like to stay with `ament-lint-jazzy`
