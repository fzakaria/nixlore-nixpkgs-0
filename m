From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mcp-server-{*}: init at 2026.1.26
Date: Thu, 02 Apr 2026 19:51:43 +0000
Message-ID: <506102.rc3030025125@nixpkgs.nixlore.dev>
In-Reply-To: <506102.patch.2d7a9fbcef47@nixpkgs.nixlore.dev>
References: <506102@nixpkgs.nixlore.dev> <506102.patch.2d7a9fbcef47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506102#discussion_r3030025125
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcp-server-fetch/package.nix b/pkgs/by-name/mc/mcp-server-fetch/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  # Tests require network access
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "mcp_server_fetch" ];
> +
> +  meta = {
> +    changelog = "https://github.com/modelcontextprotocol/servers/releases/tag/${finalAttrs.version}";
> +    description = "A Model Context Protocol server providing tools to fetch and convert web content for usage by LLMs";

```suggestion
    description = "Model Context Protocol server providing tools to fetch and convert web content for usage by LLMs";
```
