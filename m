From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amber-lsp: init at 0.1.18
Date: Fri, 31 Oct 2025 20:29:06 +0000
Message-ID: <447175.rc2482592125@nixpkgs.nixlore.dev>
In-Reply-To: <447175.rc2387956127@nixpkgs.nixlore.dev>
References: <447175@nixpkgs.nixlore.dev> <447175.rc2387956127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447175#discussion_r2482592125
X-GitHub-Login: dotlambda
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

You can now use fetchpatch.
