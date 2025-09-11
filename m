From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crates-lsp: init at 0.4.2
Date: Thu, 11 Sep 2025 18:49:53 +0000
Message-ID: <442055.rc2342053026@nixpkgs.nixlore.dev>
In-Reply-To: <442055.rc2341698629@nixpkgs.nixlore.dev>
References: <442055@nixpkgs.nixlore.dev> <442055.rc2341698629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442055#discussion_r2342053026
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crates-lsp/package.nix b/pkgs/by-name/cr/crates-lsp/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = " Language Server implementation for Cargo.toml ";
> +    homepage = "https://github.com/MathiasPius/crates-lsp";
> +    license = with lib.licenses; [ mit ];
> +    # See Cargo.toml: workspaces.metadata.dist.targets

it was a leftover from where i copied the package.nix
