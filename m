From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo: remove runtime references to cargo-bootstrap
Date: Mon, 18 May 2026 15:52:06 +0000
Message-ID: <510169.rc3260253333@nixpkgs.nixlore.dev>
In-Reply-To: <510169.rc3260196062@nixpkgs.nixlore.dev>
References: <510169@nixpkgs.nixlore.dev> <510169.rc3260196062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510169#discussion_r3260253333
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/make-rust-platform.nix b/pkgs/development/compilers/rust/make-rust-platform.nix
> @@ -72,14 +72,16 @@
> [...]
> +      };
>      };
>  })
>  // lib.optionalAttrs config.allowAliases {
> -  rust = {
> -    rustc = lib.warn "rustPlatform.rust.rustc is deprecated. Use rustc instead." rustc;
> -    cargo = lib.warn "rustPlatform.rust.cargo is deprecated. Use cargo instead." cargo;
> -  };

I found the justification in the commit message compelling.
