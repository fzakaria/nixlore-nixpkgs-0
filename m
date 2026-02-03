From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo-mcp: init at 2.8.0
Date: Tue, 03 Feb 2026 17:35:53 +0000
Message-ID: <486589.rc2760217436@nixpkgs.nixlore.dev>
In-Reply-To: <486589.patch.1fb1195f2e87@nixpkgs.nixlore.dev>
References: <486589@nixpkgs.nixlore.dev> <486589.patch.1fb1195f2e87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486589#discussion_r2760217436
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forgejo-mcp/package.nix b/pkgs/by-name/fo/forgejo-mcp/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    "-w"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "This Model Context Protocol (MCP) server provides tools and resources for interacting with the Forgejo (specifically Codeberg.org) REST API";
> +    homepage = "https://codeberg.org/goern/forgejo-mcp";

```suggestion
    homepage = "https://codeberg.org/goern/forgejo-mcp";
    changelog = "https://codeberg.org/goern/forgejo-mcp/src/branch/main/CHANGELOG.md";
```
