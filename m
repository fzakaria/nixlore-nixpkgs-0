From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.qcodes: 0.53.0 -> 0.54.4
Date: Mon, 19 Jan 2026 16:40:47 +0000
Message-ID: <481579.rc2705480417@nixpkgs.nixlore.dev>
In-Reply-To: <481579.patch.e29565865523@nixpkgs.nixlore.dev>
References: <481579@nixpkgs.nixlore.dev> <481579.patch.e29565865523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481579#discussion_r2705480417
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/autobahn/default.nix b/pkgs/development/python-modules/autobahn/default.nix
> @@ -2,55 +2,73 @@
> [...]
> -      hash = "sha256-JbuYWQhvjlXuHde8Z3ZSJAyrMOdIcE1GOq+Eh2HTz8c=";
> -    })
> +    # (fetchpatch2 {
> +    #   # removal of broken pytest-asyncio markers
> +    #   url = "https://github.com/crossbario/autobahn-python/commit/7bc85b34e200640ab98a41cfddb38267f39bc92e.patch";
> +    #   hash = "sha256-JbuYWQhvjlXuHde8Z3ZSJAyrMOdIcE1GOq+Eh2HTz8c=";
> +    # })
>    ];

```suggestion
```
