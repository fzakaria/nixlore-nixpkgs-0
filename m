From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncro: init at 2.4.0; init module
Date: Tue, 20 Oct 2026 20:30:50 +0000
Message-ID: <533027.rc4329968862@nixpkgs.nixlore.dev>
In-Reply-To: <533027.patch.bb8b5148f12c@nixpkgs.nixlore.dev>
References: <533027@nixpkgs.nixlore.dev> <533027.patch.bb8b5148f12c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533027#discussion_r4329968862
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nc/ncro/package.nix b/pkgs/by-name/nc/ncro/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +}:
> +let
> +  hasWild =
> +    stdenv.hostPlatform.isLinux && (stdenv.hostPlatform.isx86_64 || stdenv.hostPlatform.isAarch64);
> +in
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "ncro";
> +  version = "2.2.2";

Latest version is 2.4.0 :)
