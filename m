From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygments: 2.19.2 -> 2.20.0
Date: Tue, 31 Mar 2026 23:28:52 +0000
Message-ID: <504914.rc3018962607@nixpkgs.nixlore.dev>
In-Reply-To: <504914.patch.fb7d51fc8529@nixpkgs.nixlore.dev>
References: <504914@nixpkgs.nixlore.dev> <504914.patch.fb7d51fc8529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504914#discussion_r3018962607
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygments/default.nix b/pkgs/development/python-modules/pygments/default.nix
> @@ -14,20 +14,14 @@
> [...]
>  
> -    patches = [
> -      # https://github.com/NixOS/nixpkgs/issues/502540
> -      # https://github.com/pygments/pygments/issues/3058
> -      ./CVE-2026-4539.patch
> -    ];
> -
>      nativeBuildInputs = [ hatchling ];

```suggestion
    build-system = [ hatchling ];
```
