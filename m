From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.adbc-driver-manager: init at 1.11.0
Date: Sun, 05 Jul 2026 09:46:12 +0000
Message-ID: <534632.rc3524646934@nixpkgs.nixlore.dev>
In-Reply-To: <534632.patch.afb9cd82ef49@nixpkgs.nixlore.dev>
References: <534632@nixpkgs.nixlore.dev> <534632.patch.afb9cd82ef49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534632#discussion_r3524646934
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arrow-adbc/package.nix b/pkgs/by-name/ar/arrow-adbc/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    nanoarrow
> +    fmt
> +    gtest
> +    libpq
> +    sqlite

Please keep sorted.
