From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-mcp: init at 3.0.0-beta.10
Date: Thu, 09 Apr 2026 12:01:55 +0000
Message-ID: <491453.rc3057649658@nixpkgs.nixlore.dev>
In-Reply-To: <491453.rc2954157606@nixpkgs.nixlore.dev>
References: <491453@nixpkgs.nixlore.dev> <491453.rc2954157606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491453#discussion_r3057649658
X-GitHub-Login: sheeeng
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

Thank you for the review. Fixed with https://github.com/NixOS/nixpkgs/pull/491453#issuecomment-4214038173.
