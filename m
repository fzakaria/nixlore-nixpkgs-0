From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stilo-themes: reinit at 4.0
Date: Wed, 30 Sep 2026 12:09:01 +0000
Message-ID: <568462.rc4144396684@nixpkgs.nixlore.dev>
In-Reply-To: <568462.patch.2e815759e511@nixpkgs.nixlore.dev>
References: <568462@nixpkgs.nixlore.dev> <568462.patch.2e815759e511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568462#discussion_r4144396684
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stilo-themes/package.nix b/pkgs/by-name/st/stilo-themes/package.nix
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

I recognize this was the file as it was deleted, but we shouldn't be re-introducing (near-)toplevel `rec`s. Please switch this to `finalAttrs`.
