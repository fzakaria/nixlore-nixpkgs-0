From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fx-sh: init at 0.0.16
Date: Fri, 21 Aug 2026 17:36:08 +0000
Message-ID: <554712.rc3832362030@nixpkgs.nixlore.dev>
In-Reply-To: <554712.patch.6fb5ec6d6c84@nixpkgs.nixlore.dev>
References: <554712@nixpkgs.nixlore.dev> <554712.patch.6fb5ec6d6c84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554712#discussion_r3832362030
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fx/fx-sh/package.nix b/pkgs/by-name/fx/fx-sh/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Unix like coding agent";
> +    homepage = "https://github.com/vercel-labs/fx";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ abhi-kr-2100 ];

Also add me as a maintainer please:

```suggestion
    maintainers = with lib.maintainers; [ 
      abhi-kr-2100
      amadejkastelic
    ];
```
