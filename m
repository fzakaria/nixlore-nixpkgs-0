From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tetro-tui: init at 3.5.2
Date: Thu, 21 May 2026 01:30:57 +0000
Message-ID: <522330.rc3278096681@nixpkgs.nixlore.dev>
In-Reply-To: <522330.patch.57a524288ec9@nixpkgs.nixlore.dev>
References: <522330@nixpkgs.nixlore.dev> <522330.patch.57a524288ec9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522330#discussion_r3278096681
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tetro-tui/package.nix b/pkgs/by-name/te/tetro-tui/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-uYUbOacrgXVUZDMMAS2ni5s9Vbz6PpIpnrtM5doDU9Y=";
> +
> +  meta = {
> +    description = "Terminal-based but modern tetromino-stacking game that is very customizable and cross-platform";
> +    homepage = "https://github.com/Strophox/tetro-tui";
> +    changelog = "https://github.com/Strophox/tetro-tui/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/Strophox/tetro-tui/releases/tag/${finalAttrs.src.tag}";
```
(nit)
