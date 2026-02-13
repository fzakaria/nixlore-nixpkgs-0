From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] markitdown-mcp: init at 0.1.5b1
Date: Fri, 13 Feb 2026 12:25:05 +0000
Message-ID: <488333.rc2803955076@nixpkgs.nixlore.dev>
In-Reply-To: <488333.patch.e2cbf7353bd1@nixpkgs.nixlore.dev>
References: <488333@nixpkgs.nixlore.dev> <488333.patch.e2cbf7353bd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488333#discussion_r2803955076
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/markitdown-mcp/package.nix b/pkgs/by-name/ma/markitdown-mcp/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  passthru.updateScripts = gitUpdater { };
> +
> +  meta = {
> +    description = "An MCP server for the \"markitdown\" library";
> +    homepage = "https://github.com/microsoft/markitdown/tree/main/packages/markitdown-mcp";
> +    changelog = "https://github.com/microsoft/markitdown/releases/tag/${finalAttrs.src.tag}";
> +    license = lib.licenses.mit;
> +    maintainers = python3.pkgs.markitdown.meta.maintainers;

And I don't know about this I would rather just put this instead.
```suggestion
    maintainers = with lib.maintainers; [ malik ];
```
