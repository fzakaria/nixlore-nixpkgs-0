From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor:init at 0.1.56
Date: Sat, 20 Dec 2025 08:45:47 +0000
Message-ID: <472278.rc2636944454@nixpkgs.nixlore.dev>
In-Reply-To: <472278.patch.412a90923fdf@nixpkgs.nixlore.dev>
References: <472278@nixpkgs.nixlore.dev> <472278.patch.412a90923fdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472278#discussion_r2636944454
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/fresh-editor/package.nix b/pkgs/by-name/fr/fresh-editor/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    fi
> +  '';
> +
> +  meta = {
> +    description = "A lightweight, fast terminal-based text editor with LSP support and TypeScript plugins";
> +    homepage = "https://github.com/sinelaw/fresh";
> +    changelog = "https://github.com/sinelaw/fresh/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.gpl2;

```suggestion
    license = lib.licenses.gpl2Only;
```
