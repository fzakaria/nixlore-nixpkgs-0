From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ark: init wrapper
Date: Sat, 20 Dec 2025 18:47:34 +0000
Message-ID: <471079.rc2637271958@nixpkgs.nixlore.dev>
In-Reply-To: <471079.r3601224329@nixpkgs.nixlore.dev>
References: <471079@nixpkgs.nixlore.dev> <471079.r3601224329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471079#discussion_r2637271958
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8886,6 +8886,28 @@ with pkgs;
> [...]
> +      nlme
> +      nnet
> +      rpart
> +      spatial
> +      survival
> +    ];
> +    # Override this attribute to register additional libraries.
> +    packages = [ ];

```suggestion
    packages = [ ];
    jupyter = jupyter;
```
