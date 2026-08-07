From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.rosdistro: init at 1.0.1
Date: Fri, 07 Aug 2026 14:27:37 +0000
Message-ID: <465878.rc3736455462@nixpkgs.nixlore.dev>
In-Reply-To: <465878.patch.480c5010dc70@nixpkgs.nixlore.dev>
References: <465878@nixpkgs.nixlore.dev> <465878.patch.480c5010dc70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465878#discussion_r3736455462
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rosdistro/default.nix b/pkgs/development/python-modules/rosdistro/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  catkin-pkg,
> +  pyyaml,
> +  rospkg,
> +  # tests
> +  pytestCheckHook,
> +}:
> +
> +buildPythonPackage rec {

This can be `finalAttrs` now.
