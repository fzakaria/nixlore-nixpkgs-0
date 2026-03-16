From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/goupile: init; goupile: init at 3.12.1
Date: Mon, 16 Mar 2026 06:54:17 +0000
Message-ID: <470416.rc2938490832@nixpkgs.nixlore.dev>
In-Reply-To: <470416.patch.cd499f48bef2@nixpkgs.nixlore.dev>
References: <470416@nixpkgs.nixlore.dev> <470416.patch.cd499f48bef2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470416#discussion_r2938490832
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goupile/package.nix b/pkgs/by-name/go/goupile/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  stdenv,
> +  clangStdenv,
> +  llvmPackages,
> +  nixosTests,
> +
> +  # https://goupile.org/en/build recommends a Paranoid build
> +  # which is not bit by bit reproducible, whereas others are
> +  profile ? "Paranoid", # Debug/Fast

Add a assertion to check that `profile` is one of `Paranoid`, `Debug` or `Fast`.
