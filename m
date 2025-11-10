From: "ethanthoma" <ethanthoma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] popcorn-cli: init at 1.3.30
Date: Mon, 10 Nov 2025 18:47:40 +0000
Message-ID: <458569.rc2511609126@nixpkgs.nixlore.dev>
In-Reply-To: <458569.rc2508715153@nixpkgs.nixlore.dev>
References: <458569@nixpkgs.nixlore.dev> <458569.rc2508715153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458569#discussion_r2511609126
X-GitHub-Login: ethanthoma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/popcorn-cli/package.nix b/pkgs/by-name/po/popcorn-cli/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-eMhhoONOUNRDx+vxzkcv9AE2XE3mQ8XLH2QqlgDbXeI=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ openssl ];
> +
> +  # Version check disabled: binary reports 0.1.0 while git tag is v1.1.44

created upstream issue https://github.com/gpu-mode/popcorn-cli/issues/25
