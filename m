From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mcp-obsidian: init at 0.2.2
Date: Fri, 06 Feb 2026 13:38:32 +0000
Message-ID: <485658.rc2774201152@nixpkgs.nixlore.dev>
In-Reply-To: <485658.patch.a75f19cab45f@nixpkgs.nixlore.dev>
References: <485658@nixpkgs.nixlore.dev> <485658.patch.a75f19cab45f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485658#discussion_r2774201152
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mcp-obsidian/default.nix b/pkgs/development/python-modules/mcp-obsidian/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  # No tests included in PyPI package
> +  doCheck = false;
> +
> +  meta = {
> +    description = "MCP server to work with Obsidian via the remote REST plugin";
> +    homepage = "https://github.com/MarkusPfundstein/mcp-obsidian";
> +    license = lib.licenses.mit;
> +    maintainers = [ ];

Add yourself as maintainer
