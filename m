From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mutmut: 3.2.0 -> 3.8.0
Date: Tue, 20 Oct 2026 19:51:01 +0000
Message-ID: <571695.rc4329576092@nixpkgs.nixlore.dev>
In-Reply-To: <571695.patch.299762df7eca@nixpkgs.nixlore.dev>
References: <571695@nixpkgs.nixlore.dev> <571695.patch.299762df7eca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571695#discussion_r4329576092
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mutmut/package.nix b/pkgs/by-name/mu/mutmut/package.nix
> @@ -1,47 +1,52 @@
> [...]
> +    python3Packages.coverage
> +    python3Packages.libcst
> +    python3Packages.pytest
>    ];
> 
>    pythonImportsCheck = [ "mutmut" ];
> 
> +  passthru.updateScript = nix-update-script { };

```suggestion
```
That's the default for Python packages.
