From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/n8n: add custom nodes option
Date: Thu, 29 Jan 2026 18:13:04 +0000
Message-ID: <484577.rc2742916162@nixpkgs.nixlore.dev>
In-Reply-To: <484577.patch.267c9bbb92df@nixpkgs.nixlore.dev>
References: <484577@nixpkgs.nixlore.dev> <484577.patch.267c9bbb92df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484577#discussion_r2742916162
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n8/n8n-nodes-carbonejs/package.nix b/pkgs/by-name/n8/n8n-nodes-carbonejs/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    owner = "jreyesr";
> +    repo = "n8n-nodes-carbonejs";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-Dvl+Kc04i+hQ8rciT7n3oS4rtgke+HEqUszJnQa7UA0=";
> +  };
> +
> +  npmDepsHash = "sha256-3VwejuSFGvJWNsitLKfVVpB8GnkTrrf/LLobNCpy8gU=";
> +

CI is still red, `nix fmt` results in removing the whitespaces from this line:
```suggestion

```

Please keep the empty line, GitHub renders it incorrectly.
