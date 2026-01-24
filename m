From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yubikey-manager: 5.8.0 -> 5.9.0
Date: Sat, 24 Jan 2026 02:36:47 +0000
Message-ID: <482739.rc2723456707@nixpkgs.nixlore.dev>
In-Reply-To: <482739.rc2719232639@nixpkgs.nixlore.dev>
References: <482739@nixpkgs.nixlore.dev> <482739.rc2719232639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482739#discussion_r2723456707
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-pskc/default.nix b/pkgs/development/python-modules/python-pskc/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  pythonImportsCheck = [ "pskc" ];
> +
> +  meta = {
> +    changelog = "https://github.com/arthurdejong/python-pskc/releases/tag/${version}";
> +    description = "Python module for handling PSKC files";
> +    homepage = "https://github.com/arthurdejong/python-pskc";
> +    license = lib.licenses.lgpl21Plus;
> +    maintainers = [ ];

Others also don't set it for mandatory dependencies which they do not want to maintain.
