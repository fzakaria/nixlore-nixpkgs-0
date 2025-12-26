From: "cilki" <cilki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crosstool-ng: init at 1.28.0
Date: Fri, 26 Dec 2025 21:12:52 +0000
Message-ID: <473480.rc2648674040@nixpkgs.nixlore.dev>
In-Reply-To: <473480.rc2648321751@nixpkgs.nixlore.dev>
References: <473480@nixpkgs.nixlore.dev> <473480.rc2648321751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473480#discussion_r2648674040
X-GitHub-Login: cilki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crosstool-ng/package.nix b/pkgs/by-name/cr/crosstool-ng/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "crosstool-ng";
> +  version = "1.28.0";
> +
> +  src = fetchurl {
> +    url = "http://crosstool-ng.org/download/crosstool-ng/crosstool-ng-${finalAttrs.version}.tar.xz";
> +    hash = "sha256-V1DimivaXNjWeQBZJXaxZwoZh6Tc1eT2vq4JE4ofVpk=";
> +  };

Of the two options (`crosstool-ng.org` or `github.com/crosstool-ng/crosstool-ng`), I'm not sure which should be preferred as the download source. Seems like if a project has an official upstream, we should use that, but I don't think it matters that much.
