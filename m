From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi-nerdy: init at 0.0.8
Date: Tue, 19 Aug 2025 15:25:11 +0000
Message-ID: <434862.rc2285616559@nixpkgs.nixlore.dev>
In-Reply-To: <434862.patch.afdb7f1ebf42@nixpkgs.nixlore.dev>
References: <434862@nixpkgs.nixlore.dev> <434862.patch.afdb7f1ebf42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434862#discussion_r2285616559
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rofi-nerdy/package.nix b/pkgs/by-name/ro/rofi-nerdy/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    owner = "Rolv-Apneseth";
> +    repo = "rofi-nerdy";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-Sfo9p/4aqR6DRo7mXihQpn0MvVCFPh/izNQiVEzk/LM=";
> +  };
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;

Can you ask upstream to provide the `Cargo.lock` to avoid us having to provide it? Thanks. This is recommanded in https://doc.rust-lang.org/cargo/guide/cargo-toml-vs-cargo-lock.html
