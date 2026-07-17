From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bendsql: init at 0.34.2
Date: Fri, 17 Jul 2026 12:04:30 +0000
Message-ID: <537762.rc3602977339@nixpkgs.nixlore.dev>
In-Reply-To: <537762.patch.4e45f75b8e30@nixpkgs.nixlore.dev>
References: <537762@nixpkgs.nixlore.dev> <537762.patch.4e45f75b8e30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537762#discussion_r3602977339
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bendsql/package.nix b/pkgs/by-name/be/bendsql/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    changelog = "https://github.com/databendlabs/bendsql/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ mnixry ];
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +      "aarch64-darwin"
> +    ];

```suggestion
```

These are platforms built by Hydra, but I'm almost certain the package supports more platforms.
