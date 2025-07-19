From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] treewide: remove `disabled = pythonOlder` where it's matching only removed Python
Date: Sat, 19 Jul 2025 15:01:08 +0000
Message-ID: <426616.rc2217342025@nixpkgs.nixlore.dev>
In-Reply-To: <426616.rc2217267358@nixpkgs.nixlore.dev>
References: <426616@nixpkgs.nixlore.dev> <426616.rc2217267358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426616#discussion_r2217342025
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nimbo/package.nix b/pkgs/by-name/ni/nimbo/package.nix
> @@ -10,7 +10,6 @@ python3.pkgs.buildPythonApplication rec {
>    pname = "nimbo";
>    version = "0.3.0";
>    format = "setuptools";
> -  disabled = python3.pythonOlder "3.6";

~~Did I get it right tho, `staging`, not `staging-next`?~~
Yup, just found, the latter is mostly managed by Hydra
