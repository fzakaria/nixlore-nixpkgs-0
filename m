From: "AnnoyingRain5" <AnnoyingRain5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _3beans: init at 0-unstable-2026-06-17
Date: Tue, 21 Jul 2026 14:03:09 +0000
Message-ID: <528345.rc3622800855@nixpkgs.nixlore.dev>
In-Reply-To: <528345.rc3507466879@nixpkgs.nixlore.dev>
References: <528345@nixpkgs.nixlore.dev> <528345.rc3507466879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528345#discussion_r3622800855
X-GitHub-Login: AnnoyingRain5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_3/_3beans/package.nix b/pkgs/by-name/_3/_3beans/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    repo = "3Beans";
> +    rev = "2fc156ca6e2067ac8e66fcb17052f05b163c36d8";
> +    hash = "sha256-DwzHZ/hM+dJUzKT4DGxD50vK+a54JbYyusO2LtpJATo=";
> +  };
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    wxwidgets_3_3

Gotcha, if this isn't correct, I am happy to add it to buildInputs too if that helps get this merged!
