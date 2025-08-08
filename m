From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optnix: init at 0.2.0
Date: Fri, 08 Aug 2025 18:46:55 +0000
Message-ID: <426148.rc2263775600@nixpkgs.nixlore.dev>
In-Reply-To: <426148.patch.a3b6807072b8@nixpkgs.nixlore.dev>
References: <426148@nixpkgs.nixlore.dev> <426148.patch.a3b6807072b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426148#discussion_r2263775600
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/optnix/package.nix b/pkgs/by-name/op/optnix/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +      --zsh <($out/bin/optnix --completion zsh)
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    homepage = "https://github.com/water-sucks/optnix";
> +    description = "A fast options searcher for Nix module systems";

```suggestion
    description = "Options searcher for Nix module systems";
```
Not start with the definite or an indefinite article.
