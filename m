From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acsccid: 1.1.8 -> 1.1.12
Date: Mon, 25 Aug 2025 22:19:07 +0000
Message-ID: <436882.rc2299266234@nixpkgs.nixlore.dev>
In-Reply-To: <436882.patch.60795c8b3ca7@nixpkgs.nixlore.dev>
References: <436882@nixpkgs.nixlore.dev> <436882.patch.60795c8b3ca7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436882#discussion_r2299266234
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/acsccid/package.nix b/pkgs/by-name/ac/acsccid/package.nix
> @@ -14,20 +15,19 @@
> [...]
> -    owner = "acshk";
> -    repo = "acsccid";
> -    tag = "v${version}";
> -    sha256 = "12aahrvsk21qgpjwcrr01s742ixs44nmjkvcvqyzhqb307x1rrn3";
> +  src = fetchurl {
> +    url = "mirror://sourceforge/acsccid/acsccid-${finalAttrs.version}.tar.bz2";
> +    sha256 = "sha256-KPYHWlSUpWjOL9hmbEifb0pRWZtE+8k5Dh3bSNPMxb0=";
>    };

was mentioned in the first PR but i don't see a good reason to change source.
