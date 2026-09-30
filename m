From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amber-theme: reinit at 3.38-1-unstable-2026-10-01
Date: Wed, 30 Sep 2026 12:07:04 +0000
Message-ID: <568464.rc4144380554@nixpkgs.nixlore.dev>
In-Reply-To: <568464.patch.de2ff72da0a7@nixpkgs.nixlore.dev>
References: <568464@nixpkgs.nixlore.dev> <568464.patch.de2ff72da0a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568464#discussion_r4144380554
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amber-theme/package.nix b/pkgs/by-name/am/amber-theme/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  meson,
> +  ninja,
> +  sassc,
> +  gdk-pixbuf,
> +  librsvg,
> +}:
> +
> +stdenv.mkDerivation rec {

Suggestion for follow-up: is there any reason not to use `stdenvNoCC` instead?
