From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yamtrack: init at 0.26.3; nixos/yamtrack: init module; package dependencies
Date: Wed, 10 Jun 2026 01:12:02 +0000
Message-ID: <501051.rc3384825036@nixpkgs.nixlore.dev>
In-Reply-To: <501051.patch.ca440e49083d@nixpkgs.nixlore.dev>
References: <501051@nixpkgs.nixlore.dev> <501051.patch.ca440e49083d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501051#discussion_r3384825036
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yamtrack/package.nix b/pkgs/by-name/ya/yamtrack/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +    staticFiles = "${finalAttrs.finalPackage}/lib/yamtrack/staticfiles";
> +  };
> +
> +  meta = {
> +    description = "Self hosted media tracker";
> +    mainProgram = "yamtrack";
> +    homepage = "https://github.com/FuzzyGrim/Yamtrack";
> +    changelog = "https://github.com/FuzzyGrim/Yamtrack/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/FuzzyGrim/Yamtrack/releases/tag/${finalAttrs.src.tag}";
```
