From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devpi-client: 7.2.0 -> 7.2.1
Date: Fri, 20 Mar 2026 18:15:26 +0000
Message-ID: <501471.rc2967279202@nixpkgs.nixlore.dev>
In-Reply-To: <501471.patch.af3d33655bba@nixpkgs.nixlore.dev>
References: <501471@nixpkgs.nixlore.dev> <501471.patch.af3d33655bba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501471#discussion_r2967279202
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

Ideally, this would be `fetchFromGitHub` for supply-chain security.
