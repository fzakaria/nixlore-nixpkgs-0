From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] herdtools7: init at 7.58
Date: Sat, 11 Apr 2026 00:55:03 +0000
Message-ID: <502217.rc3067270591@nixpkgs.nixlore.dev>
In-Reply-To: <502217.patch.57ba93e41316@nixpkgs.nixlore.dev>
References: <502217@nixpkgs.nixlore.dev> <502217.patch.57ba93e41316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502217#discussion_r3067270591
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/herdtools7/package.nix b/pkgs/by-name/he/herdtools7/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    python3
> +  ]
> +  ++ (with ocamlPackages; [
> +    menhir
> +  ]);

```suggestion
    ocamlPackages.menhir
  ];
```
