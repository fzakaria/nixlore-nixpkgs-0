From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.duden: 0.19.1 -> 0.19.2
Date: Wed, 03 Sep 2025 19:06:52 +0000
Message-ID: <439927.rc2319931997@nixpkgs.nixlore.dev>
In-Reply-To: <439927.patch.d205a6e3d7f1@nixpkgs.nixlore.dev>
References: <439927@nixpkgs.nixlore.dev> <439927.patch.d205a6e3d7f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439927#discussion_r2319931997
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/duden/default.nix b/pkgs/development/python-modules/duden/default.nix
> @@ -14,14 +14,14 @@
> [...]
>        owner = "radomirbosak";
>        repo = "duden";
>        rev = finalAttrs.version;
> -      hash = "sha256-c6IItrjFVbsdYg3sDrExcxv7aRcKhd/M5hiZD+wBZ2Y=";
> +      hash = "sha256-wjFIlwd4qG6aG9w0VPus6BGqghwIlPC6a8m0eagvIYM=";
>      };
>  
>      nativeBuildInputs = [ poetry-core ];

```suggestion
    build-system = [ poetry-core ];
```
and use `dependencies`
