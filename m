From: "DB8LE" <DB8LE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sextractor: init at unstable-2026-03-11
Date: Sun, 30 Aug 2026 08:42:32 +0000
Message-ID: <498950.rc3888901679@nixpkgs.nixlore.dev>
In-Reply-To: <498950.rc3888134306@nixpkgs.nixlore.dev>
References: <498950@nixpkgs.nixlore.dev> <498950.rc3888134306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498950#discussion_r3888901679
X-GitHub-Login: DB8LE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sextractor/package.nix b/pkgs/by-name/se/sextractor/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    repo = "sextractor";
> +    rev = "1fd40628fec352b8ca394dee111696299bddfcb6";
> +    hash = "sha256-9NY8o7/BRb+KIG4tD+vIjxaEQ7zEgnA2MUSovDew+gY=";
> +  };
> +
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/astromatic/sextractor/pull/93.patch";

Done!
