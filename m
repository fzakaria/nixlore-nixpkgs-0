From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.catkin-pkg: (re)init at 1.1.0
Date: Mon, 29 Sep 2025 12:45:08 +0000
Message-ID: <447138.rc2387812678@nixpkgs.nixlore.dev>
In-Reply-To: <447138.patch.dff00dc5d567@nixpkgs.nixlore.dev>
References: <447138@nixpkgs.nixlore.dev> <447138.patch.dff00dc5d567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447138#discussion_r2387812678
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/catkin-pkg/default.nix b/pkgs/development/python-modules/catkin-pkg/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  version = "1.1.0";
> +
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "ros-infrastructure";
> +    repo = "catkin_pkg";
> +    rev = version;

```suggestion
    tag = version;
```
