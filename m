From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.daft: init at 0.7.14
Date: Thu, 04 Jun 2026 20:40:14 +0000
Message-ID: <526355.rc3358758377@nixpkgs.nixlore.dev>
In-Reply-To: <526355.patch.be6f179c66c8@nixpkgs.nixlore.dev>
References: <526355@nixpkgs.nixlore.dev> <526355.patch.be6f179c66c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526355#discussion_r3358758377
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/daft/default.nix b/pkgs/development/python-modules/daft/default.nix
> @@ -0,0 +1,337 @@
> [...]
> +  meta = {
> +    description = "Distributed dataframes for multimodal data";
> +    homepage = "https://github.com/Eventual-Inc/Daft";
> +    changelog = "https://github.com/Eventual-Inc/Daft/releases/tag/${finalAttrs.src.tag}";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ derdennisop ];
> +    mainProgram = "daft";
> +    platforms = lib.platforms.unix;

```suggestion
```
