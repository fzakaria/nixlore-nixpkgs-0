From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/n8n: add custom nodes option
Date: Wed, 28 Jan 2026 23:13:32 +0000
Message-ID: <484577.rc2738999683@nixpkgs.nixlore.dev>
In-Reply-To: <484577.patch.267c9bbb92df@nixpkgs.nixlore.dev>
References: <484577@nixpkgs.nixlore.dev> <484577.patch.267c9bbb92df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484577#discussion_r2738999683
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n8/n8n-nodes-carbonejs/package.nix b/pkgs/by-name/n8/n8n-nodes-carbonejs/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    hash = "sha256-Dvl+Kc04i+hQ8rciT7n3oS4rtgke+HEqUszJnQa7UA0=";
> +  };
> +
> +  npmDepsHash = "sha256-3VwejuSFGvJWNsitLKfVVpB8GnkTrrf/LLobNCpy8gU=";
> +
> +  meta = {
> +    description = "n8n community node for rendering Word templates using Carbone.js";
> +    homepage = "https://github.com/jreyesr/n8n-nodes-carbonejs";

```suggestion
    homepage = "https://github.com/jreyesr/n8n-nodes-carbonejs";
    changelog = "https://github.com/jreyesr/n8n-nodes-carbonejs/releases/tag/${finalAttrs.src.tag}";
```
