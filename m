From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.ament-lint-jazzy: init at 0.17.3-1
Date: Thu, 04 Sep 2025 20:37:34 +0000
Message-ID: <439986.rc2323499272@nixpkgs.nixlore.dev>
In-Reply-To: <439986.patch.35c1093e6ed1@nixpkgs.nixlore.dev>
References: <439986@nixpkgs.nixlore.dev> <439986.patch.35c1093e6ed1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439986#discussion_r2323499272
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ament-lint-jazzy/default.nix b/pkgs/development/python-modules/ament-lint-jazzy/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  build-system = [ setuptools ];
> +
> +  pythonImportsCheck = [ "ament_lint" ];
> +
> +  meta = {
> +    description = "providing common API for ament linter packages";
> +    homepage = "https://github.com/ros2-gbp/ament_lint-release/";
> +    license = lib.licenses.asl20; # according to https://github.com/ament/ament_lint?tab=Apache-2.0-1-ov-file

We're not fetching from that repo.
