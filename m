From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brioche: init at 0.1.6
Date: Wed, 17 Dec 2025 23:44:24 +0000
Message-ID: <471659.rc2628987193@nixpkgs.nixlore.dev>
In-Reply-To: <471659.rc2628962470@nixpkgs.nixlore.dev>
References: <471659@nixpkgs.nixlore.dev> <471659.rc2628962470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471659#discussion_r2628987193
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brioche/package.nix b/pkgs/by-name/br/brioche/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    openssl
> +  ];
> +
> +  checkFlags = [
> +    # Require internet access
> +    "--skip=test_bake_process"
> +
> +    # Error: failed to find time zone `Etc/Unknown` since there is no time zone database configured at line 1 column 415

Indeed it does! I added it to `nativeCheckInputs`.
