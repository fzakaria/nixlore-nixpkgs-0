From: "schonfinkel" <schonfinkel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.tesserocr: 2.9.2 -> 2.10.0
Date: Sun, 08 Mar 2026 15:47:25 +0000
Message-ID: <497726.rc2902011789@nixpkgs.nixlore.dev>
In-Reply-To: <497726.patch.310d2b3e33c7@nixpkgs.nixlore.dev>
References: <497726@nixpkgs.nixlore.dev> <497726.patch.310d2b3e33c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497726#discussion_r2902011789
X-GitHub-Login: schonfinkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/weblate-language-data/default.nix b/pkgs/development/python-modules/weblate-language-data/default.nix
> @@ -1,20 +1,26 @@
> [...]
> -    pname = "weblate_language_data";
> -    inherit version;
> -    hash = "sha256-0mGkNbJomRRzS9P3fuUUGl7uipAfZhesoyc7t+Ymyf4=";
> +  # src = fetchPypi {
> +  #   pname = "weblate_language_data";
> +  #   inherit version;
> +  #   hash = "sha256-cTVNQz+E4R31Cj3mrrCwwUcPkxegOVtpeb2IecxnTvQ=";
> +  # };

remove this
