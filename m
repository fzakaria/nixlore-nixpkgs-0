From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlucas: init at 21.0.2
Date: Mon, 09 Mar 2026 23:09:01 +0000
Message-ID: <491178.rc2908399667@nixpkgs.nixlore.dev>
In-Reply-To: <491178.patch.2e795a603c58@nixpkgs.nixlore.dev>
References: <491178@nixpkgs.nixlore.dev> <491178.patch.2e795a603c58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491178#discussion_r2908399667
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ml/mlucas/package.nix b/pkgs/by-name/ml/mlucas/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +let
> +
> +  platform = if stdenv.hostPlatform.system == "aarch64-linux" then "asimd" else "avx2";
> +
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "mlucas";
> +  # A specific git commit is used because there are no official GitHub releases.

Can you maybe open an issue to ask them to create git tags?
