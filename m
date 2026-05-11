From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-mcp-gateway: init at v0.36.0
Date: Mon, 11 May 2026 04:38:23 +0000
Message-ID: <482712.rc3216385084@nixpkgs.nixlore.dev>
In-Reply-To: <482712.r4260773317@nixpkgs.nixlore.dev>
References: <482712@nixpkgs.nixlore.dev> <482712.r4260773317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482712#discussion_r3216385084
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docker-mcp-gateway/package.nix b/pkgs/by-name/do/docker-mcp-gateway/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +      servers. It acts as a gateway allowing AI applications to connect to external data sources
> +      and tools through the standardized MCP protocol.
> +
> +      The plugin enables secure access to various services and APIs through Docker containers,
> +      with support for secret management and OAuth authentication flows.
> +    '';
> +    homepage = "https://github.com/docker/mcp-gateway";
> +    license = licenses.asl20;

```suggestion
    license = licenses.mit;
```
Seems like this package is MIT?
