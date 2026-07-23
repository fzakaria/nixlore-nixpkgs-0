From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] purefetch: init at 0.2.7
Date: Thu, 23 Jul 2026 22:38:53 +0000
Message-ID: <545037.rc3641828827@nixpkgs.nixlore.dev>
In-Reply-To: <545037.patch.5b86f73d01e9@nixpkgs.nixlore.dev>
References: <545037@nixpkgs.nixlore.dev> <545037.patch.5b86f73d01e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545037#discussion_r3641828827
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/purefetch/package.nix b/pkgs/by-name/pu/purefetch/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    changelog = "https://github.com/ooonea/purefetch/blob/v${finalAttrs.version}/CHANGELOG.md";
> +    license = with lib.licenses; [
> +      mit
> +      asl20
> +    ];
> +    mainProgram = "purefetch";
> +    maintainers = with lib.maintainers; [ ooonea ];
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

Nitpick:
```suggestion
    platforms = lib.platforms.unix;
```
