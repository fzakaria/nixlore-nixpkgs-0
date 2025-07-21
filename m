From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pike: init at v8.0.2020
Date: Mon, 21 Jul 2025 20:47:24 +0000
Message-ID: <427071.rc2220290627@nixpkgs.nixlore.dev>
In-Reply-To: <427071.rc2220153604@nixpkgs.nixlore.dev>
References: <427071@nixpkgs.nixlore.dev> <427071.rc2220153604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427071#discussion_r2220290627
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pike/package.nix b/pkgs/by-name/pi/pike/package.nix
> @@ -0,0 +1,196 @@
> [...]
> +  unstableGitUpdater,
> +}:
> +
> +let
> +  # Pre-built Pike binary from Debian for bootstrapping
> +  pike-bootstrap = stdenv.mkDerivation rec {
> +    pname = "pike-bootstrap";
> +    version = "8.0.1956";

This is just for bootstrapping purposes.
