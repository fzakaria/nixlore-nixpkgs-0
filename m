From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuse-zip: init at 0.7.2
Date: Thu, 25 Dec 2025 08:55:46 +0000
Message-ID: <471827.rc2646755655@nixpkgs.nixlore.dev>
In-Reply-To: <471827.patch.b00b1bbc6900@nixpkgs.nixlore.dev>
References: <471827@nixpkgs.nixlore.dev> <471827.patch.b00b1bbc6900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471827#discussion_r2646755655
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/fuse-zip/package.nix b/pkgs/by-name/fu/fuse-zip/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  fetchFromBitbucket,
> +  pkg-config,
> +  fuse,
> +  libzip,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "fuse-zip";

The project is quite dead, and I suspect it could be taken away by an update at any time, such as gcc's.
