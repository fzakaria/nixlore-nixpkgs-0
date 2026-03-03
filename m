From: "tye-exe" <tye-exe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amber-lsp: init at 0.1.18
Date: Tue, 03 Mar 2026 10:35:18 +0000
Message-ID: <447175.rc2877482590@nixpkgs.nixlore.dev>
In-Reply-To: <447175.rc2876390561@nixpkgs.nixlore.dev>
References: <447175@nixpkgs.nixlore.dev> <447175.rc2876390561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447175#discussion_r2877482590
X-GitHub-Login: tye-exe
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

Yes, I'm working on setting the directiory where the amber std is downloaded to. This will be included as part of the change. WrapProgram has been failing at the ends of five minuet builds, so it's taking some time to debug.
