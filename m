From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencart-mcp: init at 0.4.1
Date: Thu, 14 May 2026 00:43:40 +0000
Message-ID: <519437.rc3238294278@nixpkgs.nixlore.dev>
In-Reply-To: <519437.patch.27038d5c99ad@nixpkgs.nixlore.dev>
References: <519437@nixpkgs.nixlore.dev> <519437.patch.27038d5c99ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519437#discussion_r3238294278
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencart-mcp/package.nix b/pkgs/by-name/op/opencart-mcp/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  propagatedBuildInputs = with python3Packages; [
> +    fastmcp
> +    paramiko
> +    python-dotenv
> +  ];
> +
> +  meta = {
> +    description = "MCP server for OpenCart.";

```suggestion
    description = "MCP server for OpenCart";
```
