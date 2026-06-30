From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luxtorpeda: init at 76.2.0
Date: Tue, 30 Jun 2026 06:21:58 +0000
Message-ID: <504250.rc3496584397@nixpkgs.nixlore.dev>
In-Reply-To: <504250.patch.3eb9e43f6711@nixpkgs.nixlore.dev>
References: <504250@nixpkgs.nixlore.dev> <504250.patch.3eb9e43f6711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504250#discussion_r3496584397
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luxtorpeda/package.nix b/pkgs/by-name/lu/luxtorpeda/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +  steamDisplayName ? "Luxtorpeda",
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "luxtorpeda";
> +  version = "76.2.0";
> +
> +  src = fetchzip {
> +    url = "https://github.com/luxtorpeda-dev/luxtorpeda/releases/download/v${finalAttrs.version}/luxtorpeda-v${finalAttrs.version}.tar.xz";

The repo moved to https://codeberg.org/luxtorpeda/luxtorpeda
