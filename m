From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anytype-cli: init at 0.3.1
Date: Mon, 18 May 2026 14:05:47 +0000
Message-ID: <516438.rc3259517971@nixpkgs.nixlore.dev>
In-Reply-To: <516438.patch.dbfd4dad535d@nixpkgs.nixlore.dev>
References: <516438@nixpkgs.nixlore.dev> <516438.patch.dbfd4dad535d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516438#discussion_r3259517971
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anytype-cli/package.nix b/pkgs/by-name/an/anytype-cli/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Command-line interface for interacting with Anytype";
> +    homepage = "https://github.com/anyproto/anytype-cli";
> +    changelog = "https://github.com/anyproto/anytype-cli/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/anyproto/anytype-cli/releases/tag/${finalAttrs.src.tag}";
```
