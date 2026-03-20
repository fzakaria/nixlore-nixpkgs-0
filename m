From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devpi-client: 7.2.0 -> 7.2.1
Date: Fri, 20 Mar 2026 18:38:08 +0000
Message-ID: <501471.rc2967382356@nixpkgs.nixlore.dev>
In-Reply-To: <501471.rc2967279202@nixpkgs.nixlore.dev>
References: <501471@nixpkgs.nixlore.dev> <501471.rc2967279202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501471#discussion_r2967382356
X-GitHub-Login: con-f-use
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

Okay, just wasn't sure what the preferred method was and if the original packagers used PyPI for a reason.
resolved in [af3d336](https://github.com/NixOS/nixpkgs/commit/af3d33655bba70a074fe7ccbb6bccc297b970c2a)
