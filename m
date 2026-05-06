From: "asakura" <asakura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellPlugins.parquet: init at 0.22
Date: Wed, 06 May 2026 14:08:56 +0000
Message-ID: <504957.rc3196082859@nixpkgs.nixlore.dev>
In-Reply-To: <504957.rc3069834367@nixpkgs.nixlore.dev>
References: <504957@nixpkgs.nixlore.dev> <504957.rc3069834367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504957#discussion_r3196082859
X-GitHub-Login: asakura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nushell-plugin-parquet/package.nix b/pkgs/by-name/nu/nushell-plugin-parquet/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-Jt4r1fxwLBWHtXdXdsya9T8qsDPBj3LeKnhRbYNFcyY=";
> +
> +  nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
> +
> +  meta = {
> +    description = "A nushell plugin to read and write parquet files.";

Done
