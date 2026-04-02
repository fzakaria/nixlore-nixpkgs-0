From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mcp-server-{*}: init at 2026.1.26
Date: Thu, 02 Apr 2026 19:52:51 +0000
Message-ID: <506102.rc3030030804@nixpkgs.nixlore.dev>
In-Reply-To: <506102.patch.14a7c47d41aa@nixpkgs.nixlore.dev>
References: <506102@nixpkgs.nixlore.dev> <506102.patch.14a7c47d41aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506102#discussion_r3030030804
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcp-server-time/package.nix b/pkgs/by-name/mc/mcp-server-time/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [ "mcp_server_time" ];
> +
> +  meta = {
> +    changelog = "https://github.com/modelcontextprotocol/servers/releases/tag/${finalAttrs.version}";
> +    description = "A Model Context Protocol server providing tools for time queries and timezone conversions for LLMs";

```suggestion
    description = "Model Context Protocol server providing tools for time queries and timezone conversions for LLMs";
```
