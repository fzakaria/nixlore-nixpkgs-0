From: "tye-exe" <tye-exe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amber-lsp: init at 0.1.18
Date: Wed, 05 Nov 2025 21:01:47 +0000
Message-ID: <447175.rc2496149526@nixpkgs.nixlore.dev>
In-Reply-To: <447175.rc2387956127@nixpkgs.nixlore.dev>
References: <447175@nixpkgs.nixlore.dev> <447175.rc2387956127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447175#discussion_r2496149526
X-GitHub-Login: tye-exe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amber-lsp/package.nix b/pkgs/by-name/am/amber-lsp/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    owner = "amber-lang";
> +    repo = "amber-lsp";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-rVh79myF1kfYY0P8hq8ZPNXOkhGvyZZzv8SFYfRJKy8=";
> +  };
> +
> +  cargoLock = {
> +    # Upstream does not include lock file

Upstream has now included a lock file, but it's not yet in the latest release.
Is it better to patch in a lock file, use the master git branch, or something else?
