From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.random-user-agent: remove
Date: Fri, 17 Oct 2025 18:33:18 +0000
Message-ID: <452990.rc2440862458@nixpkgs.nixlore.dev>
In-Reply-To: <452990.patch.de4de850ee4d@nixpkgs.nixlore.dev>
References: <452990@nixpkgs.nixlore.dev> <452990.patch.de4de850ee4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452990#discussion_r2440862458
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conkeyscan/package.nix b/pkgs/by-name/co/conkeyscan/package.nix
> @@ -27,6 +27,8 @@ python.pkgs.buildPythonApplication rec {
>    version = "1.1.0";
>    pyproject = true;
>  
> +  dontCheckRuntimeDeps = true;

Don't do this. Write a patch instead.
