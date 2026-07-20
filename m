From: "dimkauzh" <dimkauzh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rfcat: disable for python >= 3.13
Date: Mon, 20 Jul 2026 17:06:04 +0000
Message-ID: <543171.rc3616078732@nixpkgs.nixlore.dev>
In-Reply-To: <543171.rc3615834325@nixpkgs.nixlore.dev>
References: <543171@nixpkgs.nixlore.dev> <543171.rc3615834325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543171#discussion_r3616078732
X-GitHub-Login: dimkauzh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rfcat/default.nix b/pkgs/development/python-modules/rfcat/default.nix
> @@ -17,6 +18,8 @@ buildPythonPackage rec {
>    version = "2.0.1";
>    format = "setuptools";
>  
> +  disabled = pythonAtLeast "3.13"; # rfcat only supports up to python312 due to the limitation of future-1.0.0

> There is no need for this as future is already disabled. Maybe we should instead start a tracking issue to remove all packages depending on future.

I missed that, sorry. Woops
A tracking issue sounds good, is there anything I can do? (with this pr or something else)
