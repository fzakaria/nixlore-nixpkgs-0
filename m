From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.discid: 1.3.0 -> 1.4.0
Date: Mon, 13 Apr 2026 13:34:10 +0000
Message-ID: <505135.rc3073330749@nixpkgs.nixlore.dev>
In-Reply-To: <505135.patch.3eea9d81421b@nixpkgs.nixlore.dev>
References: <505135@nixpkgs.nixlore.dev> <505135.patch.3eea9d81421b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505135#discussion_r3073330749
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/discid/default.nix b/pkgs/development/python-modules/discid/default.nix
> @@ -5,16 +5,20 @@
> [...]
> +  pytestCheckHook,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "discid";
> -  version = "1.3.0";
> +  version = "1.4.0";
>    pyproject = true;

```suggestion

  outputs = [ "out" "doc" ];

```
