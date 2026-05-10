From: "sotormd" <sotormd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inngest: init at 1.34.0
Date: Sun, 10 May 2026 04:33:00 +0000
Message-ID: <513849.rc3214307648@nixpkgs.nixlore.dev>
In-Reply-To: <513849.patch.3eef782bfb4a@nixpkgs.nixlore.dev>
References: <513849@nixpkgs.nixlore.dev> <513849.patch.3eef782bfb4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513849#discussion_r3214307648
X-GitHub-Login: sotormd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inngest/package.nix b/pkgs/by-name/in/inngest/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +    ];
> +
> +    pnpmDeps =
> +      (fetchPnpmDeps {
> +        inherit (finalAttrs) pname version src;
> +        sourceRoot = "${finalAttrs.src.name}/ui";
> +        fetcherVersion = 3;
> +        hash = "sha256-K7PPrv7ZkcoZCS1IqCIqeBgac0vlZNaBztXS2vJ0vAk=";

there is a hash mismatch, please review all hashes following update from `1.19.1` to `1.19.2`
