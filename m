From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mcp-obsidian: init at 0.2.2
Date: Fri, 06 Feb 2026 13:39:05 +0000
Message-ID: <485658.rc2774203241@nixpkgs.nixlore.dev>
In-Reply-To: <485658.patch.a75f19cab45f@nixpkgs.nixlore.dev>
References: <485658@nixpkgs.nixlore.dev> <485658.patch.a75f19cab45f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485658#discussion_r2774203241
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mcp-obsidian/default.nix b/pkgs/development/python-modules/mcp-obsidian/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  mcp,
> +  python-dotenv,
> +  requests,
> +}:
> +
> +buildPythonPackage {
> +  pname = "mcp-obsidian";
> +  version = "0.2.2";

```suggestion
  version = "0.2.1";
```

Accoring to https://github.com/MarkusPfundstein/mcp-obsidian/blob/main/pyproject.toml
