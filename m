From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yafu: init at 3.0
Date: Sat, 07 Mar 2026 18:03:24 +0000
Message-ID: <463065.rc2900159418@nixpkgs.nixlore.dev>
In-Reply-To: <463065.patch.5020bee449be@nixpkgs.nixlore.dev>
References: <463065@nixpkgs.nixlore.dev> <463065.patch.5020bee449be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463065#discussion_r2900159418
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yafu/package.nix b/pkgs/by-name/ya/yafu/package.nix
> @@ -0,0 +1,151 @@
> [...]
> +    makeWrapper
> +    gnum4
> +  ];
> +
> +  buildInputs = [
> +
> +    (gmp.override { withStatic = true; })
> +  ]

```suggestion
  buildInputs = [
    (gmp.override { withStatic = true; })
  ]
```
