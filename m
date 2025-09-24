From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpgme2: init at 2.0.1; gpgmepp, gpgmepy: init at 2.0.0
Date: Wed, 24 Sep 2025 15:55:10 +0000
Message-ID: <434821.rc2376279802@nixpkgs.nixlore.dev>
In-Reply-To: <434821.rc2347303048@nixpkgs.nixlore.dev>
References: <434821@nixpkgs.nixlore.dev> <434821.rc2347303048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434821#discussion_r2376279802
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpgme2/package.nix b/pkgs/by-name/gp/gpgme2/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +  src = fetchurl {
> +    url = "mirror://gnupg/gpgme/gpgme-${finalAttrs.version}.tar.bz2";
> +    hash = "sha256-3fFh08Qf9qP8uvS+bG4wXKTvHMPx7N/ODIwqFnwMw20=";
> +  };
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    gnupg

I am not. Again this version is based on the gpgme package.nix. What concerns come to your mind that this could pose an issue for cross, @SuperSandro2000?
