From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3.pkgs.slob: 0-unstable-20{20-06-26 -> 24-04-19}
Date: Sun, 28 Dec 2025 19:17:03 +0000
Message-ID: <454973.rc2649879410@nixpkgs.nixlore.dev>
In-Reply-To: <454973.patch.d4d45e943545@nixpkgs.nixlore.dev>
References: <454973@nixpkgs.nixlore.dev> <454973.patch.d4d45e943545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454973#discussion_r2649879410
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slob/default.nix b/pkgs/development/python-modules/slob/default.nix
> @@ -2,26 +2,40 @@
> [...]
>  }:
>  
>  buildPythonPackage {
>    pname = "slob";
> -  version = "unstable-2020-06-26";
> -  format = "setuptools";
> -  disabled = !isPy3k;
> +  version = "unstable-2024-04-19";

```suggestion
  version = "0-unstable-2024-04-19";
```

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
