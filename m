From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust-ui-cli: package init at 0.3.12
Date: Sun, 05 Apr 2026 09:34:07 +0000
Message-ID: <506881.rc3036644749@nixpkgs.nixlore.dev>
In-Reply-To: <506881.patch.95229dd61979@nixpkgs.nixlore.dev>
References: <506881@nixpkgs.nixlore.dev> <506881.patch.95229dd61979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506881#discussion_r3036644749
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rust-ui-cli/package.nix b/pkgs/by-name/ru/rust-ui-cli/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    longDescription = ''
> +      A command-line tool for the rust-ui component library. Provides commands
> +      to initialise projects, browse and install components, diff installed
> +      components against the registry, and start an MCP server for AI editor
> +      integration (Claude Code, Cursor, VS Code).
> +    '';
> +    homepage = "https://rust-ui.com/docs/components/cli";
> +    changelog = "https://github.com/rust-ui/cli/blob/master/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/rust-ui/ui/blob/main/crates/ui-cli/CHANGELOG.md";
```
they moved repos
