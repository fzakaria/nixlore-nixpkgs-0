From: "stapelberg" <stapelberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyjwkest: remove 'future' dependency to fix build
Date: Tue, 02 Dec 2025 16:46:49 +0000
Message-ID: <466877.rc2582025308@nixpkgs.nixlore.dev>
In-Reply-To: <466877.rc2582021259@nixpkgs.nixlore.dev>
References: <466877@nixpkgs.nixlore.dev> <466877.rc2582021259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466877#discussion_r2582025308
X-GitHub-Login: stapelberg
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

Also done.
