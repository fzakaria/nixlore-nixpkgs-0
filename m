From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ww-manager: init at 2.1.12
Date: Tue, 11 Aug 2026 16:26:00 +0000
Message-ID: <551550.rc3759789575@nixpkgs.nixlore.dev>
In-Reply-To: <551550.patch.7bf5024fd857@nixpkgs.nixlore.dev>
References: <551550@nixpkgs.nixlore.dev> <551550.patch.7bf5024fd857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551550#discussion_r3759789575
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ww-manager/default.nix b/pkgs/development/python-modules/ww-manager/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  disabled = pythonOlder "3.9";
> +
> +  src = fetchPypi {
> +    pname = "ww_manager";
> +    inherit version;
> +    hash = "sha256-IbhhKcWn2BhQEfKESivFeyFKYtBgo5lA6a17OPwkQjA=";
> +  };

fetchFromGitHub is preferred but not a hard requirement (especially since there are no tests)
