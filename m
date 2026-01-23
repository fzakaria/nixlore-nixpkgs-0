From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yubikey-manager: 5.8.0 -> 5.9.0
Date: Fri, 23 Jan 2026 13:20:11 +0000
Message-ID: <482739.rc2721168782@nixpkgs.nixlore.dev>
In-Reply-To: <482739.rc2719232639@nixpkgs.nixlore.dev>
References: <482739@nixpkgs.nixlore.dev> <482739.rc2719232639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482739#discussion_r2721168782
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

I really do not want to collect more maintainership of packages right now 😅
