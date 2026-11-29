From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.mcphub-nvim: provide mcp-hub executable
Date: Sun, 29 Nov 2026 07:58:25 +0000
Message-ID: <594244.rc4730562091@nixpkgs.nixlore.dev>
In-Reply-To: <594244.patch.a679e8e8db59@nixpkgs.nixlore.dev>
References: <594244@nixpkgs.nixlore.dev> <594244.patch.a679e8e8db59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594244#discussion_r4730562091
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcp-hub/package.nix b/pkgs/by-name/mc/mcp-hub/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  npmDepsHash = "sha256-nyenuxsKRAL0PU/UPSJsz8ftHIF+LBTGdygTqxti38g=";
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Centralized manager for Model Context Protocol (MCP) servers";
> +    homepage = "https://github.com/ravitemer/mcp-hub";
> +    changelog = "https://github.com/ravitemer/mcp-hub/blob/v${finalAttrs.version}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/ravitemer/mcp-hub/blob/${finalAttrs.src.rev}/CHANGELOG.md";
```
