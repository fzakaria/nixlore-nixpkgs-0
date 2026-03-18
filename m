From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-mcp: init at 3.0.0-beta.10
Date: Wed, 18 Mar 2026 15:10:43 +0000
Message-ID: <491453.rc2954157606@nixpkgs.nixlore.dev>
In-Reply-To: <491453.patch.83419e790f38@nixpkgs.nixlore.dev>
References: <491453@nixpkgs.nixlore.dev> <491453.patch.83419e790f38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491453#discussion_r2954157606
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-mcp/package.nix b/pkgs/by-name/az/azure-mcp/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +    longDescription = ''
> +      The Azure MCP Server implements the Model Context Protocol (MCP)
> +      specification to create a seamless connection between AI agents and
> +      Azure services. It provides 221+ tools for interacting with Azure
> +      resources including storage, compute, databases, and more.
> +    '';
> +    homepage = "https://github.com/microsoft/mcp";
> +    changelog = "https://github.com/microsoft/mcp/blob/main/servers/Azure.Mcp.Server/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/microsoft/mcp/blob/Template.Mcp.Server-${version}/servers/Azure.Mcp.Server/CHANGELOG.md";
```
