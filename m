From: "dstremur" <dstremur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optnix: init at 0.2.0
Date: Thu, 17 Jul 2025 18:07:58 +0000
Message-ID: <426148.rc2213977597@nixpkgs.nixlore.dev>
In-Reply-To: <426148.patch.a3b6807072b8@nixpkgs.nixlore.dev>
References: <426148@nixpkgs.nixlore.dev> <426148.patch.a3b6807072b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426148#discussion_r2213977597
X-GitHub-Login: dstremur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/optnix/package.nix b/pkgs/by-name/op/optnix/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +      --zsh <($out/bin/optnix --completion zsh)
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    homepage = "https://github.com/water-sucks/optnix";
> +    description = "A fast options searcher for Nix module systems";

Maybe add the changelog

```suggestion
    description = "A fast options searcher for Nix module systems";
    changelog = "https://github.com/water-sucks/optnix/releases/tag/v${finalAttrs.version}";
```
