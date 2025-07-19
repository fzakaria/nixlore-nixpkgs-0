From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] treewide: remove `disabled = pythonOlder` where it's matching only removed Python
Date: Sat, 19 Jul 2025 10:13:55 +0000
Message-ID: <426616.rc2217267358@nixpkgs.nixlore.dev>
In-Reply-To: <426616.patch.389112ab4a9f@nixpkgs.nixlore.dev>
References: <426616@nixpkgs.nixlore.dev> <426616.patch.389112ab4a9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426616#discussion_r2217267358
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nimbo/package.nix b/pkgs/by-name/ni/nimbo/package.nix
> @@ -10,7 +10,6 @@ python3.pkgs.buildPythonApplication rec {
>    pname = "nimbo";
>    version = "0.3.0";
>    format = "setuptools";
> -  disabled = python3.pythonOlder "3.6";

Maybe target staging with this PR, because this will create merge conflicts with the recent changes for `format = "setuptools"` -> `pyproject = true`.
