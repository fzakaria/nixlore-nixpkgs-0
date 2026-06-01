From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentofu-mcp-server: init at 1.0.0
Date: Mon, 01 Jun 2026 16:16:50 +0000
Message-ID: <524062.rc3335586821@nixpkgs.nixlore.dev>
In-Reply-To: <524062.patch.d0a6e1a3fc69@nixpkgs.nixlore.dev>
References: <524062@nixpkgs.nixlore.dev> <524062.patch.d0a6e1a3fc69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524062#discussion_r3335586821
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentofu-mcp-server/package.nix b/pkgs/by-name/op/opentofu-mcp-server/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +      --add-flags "$out/lib/opentofu-mcp-server/dist/local.js"
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "OpenTofu MCP server for accessing the OpenTofu Registry";
> +    homepage = "https://github.com/opentofu/opentofu-mcp-server";
> +    changelog = "https://github.com/opentofu/opentofu-mcp-server/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/opentofu/opentofu-mcp-server/releases/tag/${finalAttrs.src.tag}";
```
nitpick
