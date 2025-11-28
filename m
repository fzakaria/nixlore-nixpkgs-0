From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spec-kit: init at 0.0.86
Date: Fri, 28 Nov 2025 16:41:25 +0000
Message-ID: <460846.rc2572131737@nixpkgs.nixlore.dev>
In-Reply-To: <460846.patch.c36a304f5981@nixpkgs.nixlore.dev>
References: <460846@nixpkgs.nixlore.dev> <460846.patch.c36a304f5981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460846#discussion_r2572131737
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spec-kit/package.nix b/pkgs/by-name/sp/spec-kit/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    ]
> +    ++ httpx.optional-dependencies.socks;
> +
> +  pythonImportsCheck = [
> +    "specify_cli"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };

```suggestion
```
That's the default for Python packages.
