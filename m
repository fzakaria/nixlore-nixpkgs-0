From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fx-sh: init at 0.0.16
Date: Sat, 24 Oct 2026 04:46:15 +0000
Message-ID: <554712.rc4366022626@nixpkgs.nixlore.dev>
In-Reply-To: <554712.patch.6fb5ec6d6c84@nixpkgs.nixlore.dev>
References: <554712@nixpkgs.nixlore.dev> <554712.patch.6fb5ec6d6c84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554712#discussion_r4366022626
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fx/fx-sh/package.nix b/pkgs/by-name/fx/fx-sh/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +}:
> +
> +let
> +  zig = zig_0_16;
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "fx-sh";
> +  version = "0.0.4";

Bump
