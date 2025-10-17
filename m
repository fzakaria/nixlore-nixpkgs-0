From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.random-user-agent: remove
Date: Fri, 17 Oct 2025 19:57:27 +0000
Message-ID: <452990.rc2441089877@nixpkgs.nixlore.dev>
In-Reply-To: <452990.patch.de4de850ee4d@nixpkgs.nixlore.dev>
References: <452990@nixpkgs.nixlore.dev> <452990.patch.de4de850ee4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452990#discussion_r2441089877
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conkeyscan/package.nix b/pkgs/by-name/co/conkeyscan/package.nix
> @@ -26,14 +27,22 @@ python.pkgs.buildPythonApplication rec {
>    pname = "conkeyscan";
>    version = "1.1.0";
>    pyproject = true;
> -
> +

don't add leading whitespace
