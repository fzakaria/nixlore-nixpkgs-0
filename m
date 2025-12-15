From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] treewide: fix many missing srcs in python3Packages
Date: Mon, 15 Dec 2025 20:48:24 +0000
Message-ID: <470777.rc2620802265@nixpkgs.nixlore.dev>
In-Reply-To: <470777.patch.14912f5c9667@nixpkgs.nixlore.dev>
References: <470777@nixpkgs.nixlore.dev> <470777.patch.14912f5c9667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470777#discussion_r2620802265
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hoomd-blue/default.nix b/pkgs/development/python-modules/hoomd-blue/default.nix
> @@ -24,10 +24,11 @@ buildPythonPackage rec {
> [...]
>    pyproject = false; # Built with cmake
>  
> -  src = fetchgit {
> -    url = "https://bitbucket.org/glotzer/hoomd-blue";
> +  src = fetchFromGitHub {
> +    owner = "glotzerlab";
> +    repo = "hoomd-blue";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
