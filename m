From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdirsyncer: 0.19.3 -> 0.20.0
Date: Fri, 29 Aug 2025 13:48:05 +0000
Message-ID: <438244.rc2310212284@nixpkgs.nixlore.dev>
In-Reply-To: <438244.patch.4e44c62c99b3@nixpkgs.nixlore.dev>
References: <438244@nixpkgs.nixlore.dev> <438244.patch.4e44c62c99b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438244#discussion_r2310212284
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vdirsyncer/default.nix b/pkgs/development/python-modules/vdirsyncer/default.nix
> @@ -29,36 +29,22 @@
>  
>  buildPythonPackage rec {
>    pname = "vdirsyncer";
> -  version = "0.19.3";
> +  version = "0.20.0";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.7";

```suggestion
```

noop, we don't have anything older than 3.10.

https://github.com/pimutils/vdirsyncer/blob/8803d5a0865360bc9e69d8bf7c98bc87d7ed8883/pyproject.toml#L17
