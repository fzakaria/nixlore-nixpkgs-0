From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py-cpuinfo: 9.0.0 -> 9.0.0-unstable-2022-11-20
Date: Fri, 09 Jan 2026 09:43:48 +0000
Message-ID: <478273.rc2675511993@nixpkgs.nixlore.dev>
In-Reply-To: <478273.patch.9f65344b42c0@nixpkgs.nixlore.dev>
References: <478273@nixpkgs.nixlore.dev> <478273.patch.9f65344b42c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478273#discussion_r2675511993
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-cpuinfo/default.nix b/pkgs/development/python-modules/py-cpuinfo/default.nix
> @@ -10,16 +10,16 @@
>  
>  buildPythonPackage rec {
>    pname = "py-cpuinfo";
> -  version = "9.0.0";
> +  version = "9.0.0-unstable-2022-11-20";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
