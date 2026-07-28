From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semcode: init at 0.1.1
Date: Tue, 28 Jul 2026 14:16:20 +0000
Message-ID: <543230.rc3666286510@nixpkgs.nixlore.dev>
In-Reply-To: <543230.patch.690ba546c221@nixpkgs.nixlore.dev>
References: <543230@nixpkgs.nixlore.dev> <543230.patch.690ba546c221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543230#discussion_r3666286510
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/semcode/package.nix b/pkgs/by-name/se/semcode/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +  env = {
> +    OPENSSL_NO_VENDOR = true;
> +    PROTOC = lib.getExe' protobuf "protoc";
> +    ZSTD_SYS_USE_PKG_CONFIG = true;
> +  };
> +
> +  # Skip git tests that need git repository

Why not adding `gitMinimal` to `nativeCheckInputs`?
