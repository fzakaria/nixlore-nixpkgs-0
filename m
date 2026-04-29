From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crosstool-ng: init at 1.28.0
Date: Wed, 29 Apr 2026 00:27:48 +0000
Message-ID: <473480.rc3157979240@nixpkgs.nixlore.dev>
In-Reply-To: <473480.rc2648321751@nixpkgs.nixlore.dev>
References: <473480@nixpkgs.nixlore.dev> <473480.rc2648321751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473480#discussion_r3157979240
X-GitHub-Login: SuperSandro2000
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

We often use the gitub archive as the developer often include pre-generated autotools files or rarely do ninja updates which make the download less trustworthy.
