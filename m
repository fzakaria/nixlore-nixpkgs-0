From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crates-lsp: init at 0.4.2
Date: Thu, 11 Sep 2025 16:30:14 +0000
Message-ID: <442055.rc2341698629@nixpkgs.nixlore.dev>
In-Reply-To: <442055.patch.4a09f3a1f581@nixpkgs.nixlore.dev>
References: <442055@nixpkgs.nixlore.dev> <442055.patch.4a09f3a1f581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442055#discussion_r2341698629
X-GitHub-Login: acid-bong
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

where is this from? the [actual source](https://github.com/MathiasPius/crates-lsp/blob/28cce5179af35e810f0750fd8d8b353f22979ac3/Cargo.toml) doesn't contain those
