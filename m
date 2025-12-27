From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bolt-launcher: 0.20.0 -> 0.20.6
Date: Sat, 27 Dec 2025 23:22:34 +0000
Message-ID: <466944.rc2649376440@nixpkgs.nixlore.dev>
In-Reply-To: <466944.patch.1ca4f521dd58@nixpkgs.nixlore.dev>
References: <466944@nixpkgs.nixlore.dev> <466944.patch.1ca4f521dd58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466944#discussion_r2649376440
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
> @@ -23,34 +23,38 @@
> [...]
> +      hash = "sha256-m0s+RNoHJ//HGTZ3zU+sW+MXM1/GcQbMbBmAJfy47W0=";
>      };
>  
>      nativeBuildInputs = [
>        cmake
>        ninja
>        luajit
> +      pkg-config

Not sure why the duplicated pkg-config, did you mean to re-order it?
