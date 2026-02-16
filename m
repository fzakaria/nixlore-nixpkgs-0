From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] markitdown-mcp: init at 0.1.5b1
Date: Mon, 16 Feb 2026 23:39:43 +0000
Message-ID: <488333.rc2814382136@nixpkgs.nixlore.dev>
In-Reply-To: <488333.patch.e2cbf7353bd1@nixpkgs.nixlore.dev>
References: <488333@nixpkgs.nixlore.dev> <488333.patch.e2cbf7353bd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488333#discussion_r2814382136
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/markitdown-mcp/package.nix b/pkgs/by-name/ma/markitdown-mcp/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  pythonImportsCheck = [
> +    "markitdown_mcp"
> +  ];
> +
> +  passthru.updateScripts = gitUpdater { };
> +
> +  meta = {
> +    description = "An MCP server for the \"markitdown\" library";

```suggestion
    description = "MCP server for the markitdown library";
```
