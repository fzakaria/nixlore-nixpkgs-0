From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wyoming-piper: relax constraint on regex dependency
Date: Mon, 01 Sep 2025 21:11:44 +0000
Message-ID: <439286.rc2314573305@nixpkgs.nixlore.dev>
In-Reply-To: <439286.patch.2ad5124a6f2c@nixpkgs.nixlore.dev>
References: <439286@nixpkgs.nixlore.dev> <439286.patch.2ad5124a6f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439286#discussion_r2314573305
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wy/wyoming-piper/package.nix b/pkgs/by-name/wy/wyoming-piper/package.nix
> @@ -20,6 +20,10 @@ python3Packages.buildPythonApplication rec {
> [...]
>    ];
>  
> +  patches = [
> +    ./use-regex-2025.7.34.patch
> +  ];
> +
>    pythonRelaxDeps = [
>      "wyoming"

```suggestion
    "regex"
    "wyoming"
```

That is all that's needed.
