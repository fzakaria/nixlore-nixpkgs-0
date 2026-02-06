From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mcp-obsidian: init at 0.2.2
Date: Fri, 06 Feb 2026 13:40:22 +0000
Message-ID: <485658.rc2774208424@nixpkgs.nixlore.dev>
In-Reply-To: <485658.patch.a75f19cab45f@nixpkgs.nixlore.dev>
References: <485658@nixpkgs.nixlore.dev> <485658.patch.a75f19cab45f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485658#discussion_r2774208424
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mcp-obsidian/default.nix b/pkgs/development/python-modules/mcp-obsidian/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    mcp
> +    python-dotenv
> +    requests
> +  ];
> +
> +  # pythonImportsCheck disabled because the module requires OBSIDIAN_API_KEY
> +  # environment variable to be set at import time
> +  pythonImportsCheck = [ ];

```suggestion
  doInstallCheck = false;
```
