From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhhyou-plugins: init at 0.67.0
Date: Tue, 28 Oct 2025 10:55:27 +0000
Message-ID: <456155.rc2469047905@nixpkgs.nixlore.dev>
In-Reply-To: <456155.patch.34cb8d1d0948@nixpkgs.nixlore.dev>
References: <456155@nixpkgs.nixlore.dev> <456155.patch.34cb8d1d0948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456155#discussion_r2469047905
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uh/uhhyou-plugins/package.nix b/pkgs/by-name/uh/uhhyou-plugins/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +  libXinerama,
> +  libXcursor,
> +  pango,
> +  gtkmm3,
> +  sqlite,
> +}:
> +
> +stdenv.mkDerivation rec {

Nowadays people use a function as an argument to `stdenv.mkDerivation`, with the single argument `finalAttrs`. I'd recommend switching to this pattern as it is more modern and using `rec` (in general) is discouraged.
