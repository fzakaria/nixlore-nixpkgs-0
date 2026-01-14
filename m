From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] treewide: remove superfluous pythonOlder "3.7"
Date: Wed, 14 Jan 2026 10:02:04 +0000
Message-ID: <479981.rc2689770198@nixpkgs.nixlore.dev>
In-Reply-To: <479981.patch.0005c9aa93c5@nixpkgs.nixlore.dev>
References: <479981@nixpkgs.nixlore.dev> <479981.patch.0005c9aa93c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479981#discussion_r2689770198
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyter-server-fileid/default.nix b/pkgs/development/python-modules/jupyter-server-fileid/default.nix
> @@ -16,8 +15,6 @@ buildPythonPackage rec {
>    version = "0.9.3";
>    pyproject = true;
>  
> -  disables = pythonOlder "3.7";

This causes some rebuilds due to a typo: disable**s**.
