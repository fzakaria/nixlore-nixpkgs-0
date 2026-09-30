From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zuki-themes: reinit at 4.0-unstable-2026-10-01
Date: Wed, 30 Sep 2026 12:06:58 +0000
Message-ID: <568463.rc4144379768@nixpkgs.nixlore.dev>
In-Reply-To: <568463.patch.84a2840a9bd0@nixpkgs.nixlore.dev>
References: <568463@nixpkgs.nixlore.dev> <568463.patch.84a2840a9bd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568463#discussion_r4144379768
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zu/zuki-themes/package.nix b/pkgs/by-name/zu/zuki-themes/package.nix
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
