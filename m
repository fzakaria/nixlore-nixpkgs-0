From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v-analyzer: init at 0.0.6-unstable-2025-12-26
Date: Thu, 17 Jul 2025 04:57:48 +0000
Message-ID: <425973.rc2212257796@nixpkgs.nixlore.dev>
In-Reply-To: <425973.patch.f159519e8362@nixpkgs.nixlore.dev>
References: <425973@nixpkgs.nixlore.dev> <425973.patch.f159519e8362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425973#discussion_r2212257796
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/v-/v-analyzer/package.nix b/pkgs/by-name/v-/v-analyzer/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    description = "The @vlang language server, for all your editing needs like go-to-definition, code completion, type hints, and more";
> +    homepage = "https://github.com/vlang/v-analyzer";
> +    changelog = "https://github.com/vlang/v-analyzer/releases/tag/${finalAttrs.version}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ cilki ];
> +    platforms = platforms.unix;
> +    mainProgram = "v-analyzer";
> +  };

```suggestion
  meta = {
    description = "The @vlang language server, for all your editing needs like go-to-definition, code completion, type hints, and more";
    homepage = "https://github.com/vlang/v-analyzer";
    changelog = "https://github.com/vlang/v-analyzer/releases/tag/${finalAttrs.version}";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ cilki ];
    platforms = lib.platforms.unix;
    mainProgram = "v-analyzer";
  };
```
