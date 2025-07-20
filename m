From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] treewide: remove `disabled = pythonOlder` where it's matching only removed Python
Date: Sun, 20 Jul 2025 10:15:38 +0000
Message-ID: <426616.rc2217749948@nixpkgs.nixlore.dev>
In-Reply-To: <426616.rc2217732219@nixpkgs.nixlore.dev>
References: <426616@nixpkgs.nixlore.dev> <426616.rc2217732219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426616#discussion_r2217749948
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-fulltoc/default.nix b/pkgs/development/python-modules/sphinxcontrib-fulltoc/default.nix
> @@ -14,7 +14,6 @@ buildPythonPackage rec {
>  
>    # pkgutil namespaces are broken in nixpkgs (because they can't scan multiple
>    # directories). But python2 is EOL, so not supporting it, should be ok.
> -  disabled = pythonOlder "3";

Split what exactly, the cleanup commit? into automated and manual parts?
