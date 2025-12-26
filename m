From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crosstool-ng: init at 1.28.0
Date: Fri, 26 Dec 2025 14:35:55 +0000
Message-ID: <473480.rc2648321751@nixpkgs.nixlore.dev>
In-Reply-To: <473480.patch.0a8f90efb2a3@nixpkgs.nixlore.dev>
References: <473480@nixpkgs.nixlore.dev> <473480.patch.0a8f90efb2a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473480#discussion_r2648321751
X-GitHub-Login: DieracDelta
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

I'm relatively new to nixpkgs conventions: is there a reason to prefer fetchurl over fetchFromGithub with a tag? The latter I've seen more often, but I'm not sure if there's any implicit (or explicit) reason for that
