From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devpi-client: 7.2.0 -> 7.2.1
Date: Sat, 21 Mar 2026 01:23:37 +0000
Message-ID: <501471.rc2968633120@nixpkgs.nixlore.dev>
In-Reply-To: <501471.rc2967279202@nixpkgs.nixlore.dev>
References: <501471@nixpkgs.nixlore.dev> <501471.rc2967279202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501471#discussion_r2968633120
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devpi-client/package.nix b/pkgs/by-name/de/devpi-client/package.nix
> @@ -10,13 +10,13 @@
>  
>  python3.pkgs.buildPythonApplication (finalAttrs: {
>    pname = "devpi-client";
> -  version = "7.2.0";
> +  version = "7.2.1";
>    pyproject = true;
>  
>    src = fetchPypi {

Using PyPi was _easy_ and common in the early days. In some rare cases, the PyPi build contains bundled resources. 

We didn't start the pypi->github migration in earnest until last year and the high-profile supply chain incidents (malware getting pushed to pypi, npm, etc.)
