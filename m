From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Adding Atuin-Desktop to Nix Packages
Date: Fri, 03 Oct 2025 07:06:08 +0000
Message-ID: <448104.rc2400998241@nixpkgs.nixlore.dev>
In-Reply-To: <448104.rc2400835912@nixpkgs.nixlore.dev>
References: <448104@nixpkgs.nixlore.dev> <448104.rc2400835912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448104#discussion_r2400998241
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atuin-desktop/package..nix b/pkgs/by-name/at/atuin-desktop/package..nix
> @@ -0,0 +1,128 @@
> [...]
> +  libsoup_3,
> +  glib,
> +  glib-networking,
> +  gcc,
> +  pkg-config,
> +}:
> +
> +stdenv.mkDerivation rec {

1. True, we are using the default `mkDerivation` here. Never mind.
2. Sure.

Consider this issue resolved.
