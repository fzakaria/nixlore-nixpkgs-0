From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-token: init at unstable-2025-12-04
Date: Tue, 09 Jun 2026 18:54:42 +0000
Message-ID: <528055.rc3383099164@nixpkgs.nixlore.dev>
In-Reply-To: <528055.patch.d6dc50cd59e3@nixpkgs.nixlore.dev>
References: <528055@nixpkgs.nixlore.dev> <528055.patch.d6dc50cd59e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528055#discussion_r3383099164
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cc-token/package.nix b/pkgs/by-name/cc/cc-token/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    installShellFiles
> +  ];
> +
> +  vendorHash = "sha256-isnQwGIFPon1STxHY/X87SYRMz8VqpBOJ0aeUF9hf9o=";
> +
> +  postInstall = ''
> +    export ANTHROPIC_API_KEY=placeholder
> +    installShellCompletion --cmd cc-token \

does this software assume that ANTHROPIC_API_KEY is always set in env? extremely goofy design.
