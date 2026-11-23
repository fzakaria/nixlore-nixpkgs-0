From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.linkify-it-py: 2.0.3 -> 2.2.0
Date: Mon, 23 Nov 2026 05:35:05 +0000
Message-ID: <591951.rc4662152866@nixpkgs.nixlore.dev>
In-Reply-To: <591951.patch.8d87693c7477@nixpkgs.nixlore.dev>
References: <591951@nixpkgs.nixlore.dev> <591951.patch.8d87693c7477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591951#discussion_r4662152866
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/linkify-it-py/default.nix b/pkgs/development/python-modules/linkify-it-py/default.nix
> @@ -3,34 +3,35 @@
> [...]
>      repo = "linkify-it-py";
> -    tag = "v${version}";
> -    hash = "sha256-BLwIityUZDVdSbvTpLf6QUlZUavWzG/45Nfffn18/vU=";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-uFZBEBlM5IDN64ZydeNsUAZ2ssO4XRFPqPv5RoKEWwY=";
>    };
>  
>    nativeBuildInputs = [ setuptools ];

```suggestion
  build-system = [ setuptools ];
```
