From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyjwkest: remove 'future' dependency to fix build
Date: Tue, 02 Dec 2025 16:45:36 +0000
Message-ID: <466877.rc2582021259@nixpkgs.nixlore.dev>
In-Reply-To: <466877.patch.dbefe89d9e3c@nixpkgs.nixlore.dev>
References: <466877@nixpkgs.nixlore.dev> <466877.patch.dbefe89d9e3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466877#discussion_r2582021259
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyjwkest/default.nix b/pkgs/development/python-modules/pyjwkest/default.nix
> @@ -1,35 +1,48 @@
> [...]
>  buildPythonPackage rec {
>    pname = "pyjwkest";
> -  version = "1.4.2";
> -  format = "setuptools";
> +  version = "1.4.4";
> +  pyproject = true;
>  
>    meta = {

could you also move meta to the bottom?
