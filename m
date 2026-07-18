From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] norgolith: 0.4.0 -> 1.3.1, norgolith-mcp: init at 1.1.0, norgolith-plugin-sdk: init at 1.1.1
Date: Sat, 18 Jul 2026 12:56:06 +0000
Message-ID: <543045.rc3608400831@nixpkgs.nixlore.dev>
In-Reply-To: <543045.patch.37f92859511f@nixpkgs.nixlore.dev>
References: <543045@nixpkgs.nixlore.dev> <543045.patch.37f92859511f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543045#discussion_r3608400831
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/norgolith-mcp/package.nix b/pkgs/by-name/no/norgolith-mcp/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  cargoRoot = "norgolith-mcp";
> +  buildAndTestSubdir = "norgolith-mcp";
> +
> +  meta = {
> +    description = "MCP (Model Context Protocol) server for Norgolith documentation";
> +    homepage = "https://norgolith.amartin.beer";
> +    changelog = "https://github.com/norgolith/core/releases/tag/${finalAttrs.pname}-v${finalAttrs.version}";

see below
