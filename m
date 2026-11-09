From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdfium2: 5.14.0 -> 5.15.1
Date: Mon, 09 Nov 2026 01:08:29 +0000
Message-ID: <585176.rc4508600397@nixpkgs.nixlore.dev>
In-Reply-To: <585176.patch.005607d42905@nixpkgs.nixlore.dev>
References: <585176@nixpkgs.nixlore.dev> <585176.patch.005607d42905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585176#discussion_r4508600397
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypdfium2/default.nix b/pkgs/development/python-modules/pypdfium2/default.nix
> @@ -96,23 +74,7 @@ buildPythonPackage rec {
> [...]
> -        gzip
> -        jq
> -        nix
> -        nix-update
> -      ];
> -      text = builtins.readFile ./update.sh;
> -    });
> +    updateScript = nix-update-script { };

```suggestion
```
That's the default for Python packages.
