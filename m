From: "beeb" <beeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amber-lsp: init at 0.1.18
Date: Tue, 03 Mar 2026 06:35:01 +0000
Message-ID: <447175.rc2876390561@nixpkgs.nixlore.dev>
In-Reply-To: <447175.patch.6402dc3b86d7@nixpkgs.nixlore.dev>
References: <447175@nixpkgs.nixlore.dev> <447175.patch.6402dc3b86d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447175#discussion_r2876390561
X-GitHub-Login: beeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amber-lsp/package.nix b/pkgs/by-name/am/amber-lsp/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "amber-lsp";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-rVh79myF1kfYY0P8hq8ZPNXOkhGvyZZzv8SFYfRJKy8=";
> +  };
> +
> +  cargoLock = {
> +    # Upstream does not include lock file
> +    lockFile = ./Cargo.lock;

No need for this, you can now just include the `cargoHash` since the upstream repo has it committed.
