From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.browserforge: fix browserforge 1.2.3
Date: Mon, 13 Oct 2025 04:59:50 +0000
Message-ID: <451545.rc2425221017@nixpkgs.nixlore.dev>
In-Reply-To: <451545.patch.7c5cf9a96982@nixpkgs.nixlore.dev>
References: <451545@nixpkgs.nixlore.dev> <451545.patch.7c5cf9a96982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451545#discussion_r2425221017
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/browserforge/default.nix b/pkgs/development/python-modules/browserforge/default.nix
> @@ -1,49 +1,69 @@
> [...]
>    pname = "browserforge";
>    version = "1.2.3";
> -  pyproject = true;
> +  format = "pyproject";
>  
> -  disabled = pythonOlder "3.11";
> -
> -  src = fetchFromGitHub {

Not this either.
