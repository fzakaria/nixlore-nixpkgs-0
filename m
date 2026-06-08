From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] context-mode: init at 1.0.143
Date: Mon, 08 Jun 2026 16:42:37 +0000
Message-ID: <524065.rc3374887580@nixpkgs.nixlore.dev>
In-Reply-To: <524065.patch.a4702f0b5a03@nixpkgs.nixlore.dev>
References: <524065@nixpkgs.nixlore.dev> <524065.patch.a4702f0b5a03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524065#discussion_r3374887580
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/context-mode/package.nix b/pkgs/by-name/co/context-mode/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Context window optimization MCP server for AI coding agents";
> +    homepage = "https://github.com/mksglu/context-mode";
> +    # Elastic License v2 — source-available, not OSI open source

```suggestion
```
