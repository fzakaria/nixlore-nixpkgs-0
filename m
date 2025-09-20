From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hx-lsp: init at 0.2.11
Date: Sat, 20 Sep 2025 05:33:07 +0000
Message-ID: <444199.rc2365335001@nixpkgs.nixlore.dev>
In-Reply-To: <444199.patch.73c46577d4dc@nixpkgs.nixlore.dev>
References: <444199@nixpkgs.nixlore.dev> <444199.patch.73c46577d4dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444199#discussion_r2365335001
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hx/hx-lsp/package.nix b/pkgs/by-name/hx/hx-lsp/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  meta = {
> +    description = "lsp for helix , support snippets, actions";
> +    homepage = "https://github.com/erasin/hx-lsp";
> +    changelog = "https://github.com/erasin/hx-lsp/releases/tag/${finalAttrs.version}";
> +    mainProgram = "hx-lsp";
> +    license = lib.licenses.mit;
> +

```suggestion
```
