From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] garage: enable on darwin, move to by-name
Date: Sun, 22 Nov 2026 19:38:46 +0000
Message-ID: <585360.rc4659662204@nixpkgs.nixlore.dev>
In-Reply-To: <585360.patch.2f19487e739a@nixpkgs.nixlore.dev>
References: <585360@nixpkgs.nixlore.dev> <585360.patch.2f19487e739a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585360#discussion_r4659662204
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/garage_1/package.nix b/pkgs/by-name/ga/garage_1/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    "sqlite"
> +    "syslog"
> +    "telemetry-otlp"
> +  ];
> +
> +  meta = {
> +    description = "S3-compatible object store for small self-hosted geo-distributed deployments";
> +    changelog = "https://git.deuxfleurs.fr/Deuxfleurs/garage/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://git.deuxfleurs.fr/Deuxfleurs/garage/releases/tag/${finalAttrs.src.tag}";
```
