From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariannefont: init at 0-unstable-2021-12-05
Date: Sun, 31 May 2026 18:54:48 +0000
Message-ID: <526013.rc3330756060@nixpkgs.nixlore.dev>
In-Reply-To: <526013.patch.45e23b018714@nixpkgs.nixlore.dev>
References: <526013@nixpkgs.nixlore.dev> <526013.patch.45e23b018714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526013#discussion_r3330756060
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mariannefont/package.nix b/pkgs/by-name/ma/mariannefont/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    homepage = "https://www.info.gouv.fr/marque-de-letat/la-typographie";
> +    description = "Marianne is the font to be used in official French State
> +    communication.";
> +    # Seems the official website forbid the use of the font for non-State
> +    # communication, but the official decree
> +    # https://www.legifrance.gouv.fr/circulaire/id/44935 is not that clear
> +    # on that matter
> +    license = lib.licenses.unfreeRedistributable;

Is it crystal clear that we can legally redistribute this font? If not, should we perhaps use `lib.licenses.unfree`?
