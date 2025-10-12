From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cryptography{,.vectors}: 46.0.1 -> 46.0.2
Date: Sun, 12 Oct 2025 10:31:01 +0000
Message-ID: <451290.rc2423476837@nixpkgs.nixlore.dev>
In-Reply-To: <451290.patch.793760ff9576@nixpkgs.nixlore.dev>
References: <451290@nixpkgs.nixlore.dev> <451290.patch.793760ff9576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451290#discussion_r2423476837
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptography/vectors.nix b/pkgs/development/python-modules/cryptography/vectors.nix
> @@ -1,22 +1,27 @@
> [...]
> +
> +  patches = [
> +    (fetchpatch2 {
> +      url = "https://github.com/pyca/cryptography/commit/5f311c1cbe09ddea6136b0bb737fb7df6df1b923.patch?full_index=1";
> +      stripLen = 1;
> +      includes = [ "pyproject.toml" ];
> +      hash = "sha256-OdHK0OGrvOi3mS0q+v8keDLvKxtgQkDkHQSYnmC/vd4=";
> +    })

Please, provide a `name` for this patch and add a comment explaining what it does and why we need it.
