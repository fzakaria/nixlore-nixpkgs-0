From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hol: k.14 -> 4-trindemossen-2
Date: Mon, 08 Jun 2026 16:34:04 +0000
Message-ID: <509573.rc3374841067@nixpkgs.nixlore.dev>
In-Reply-To: <509573.patch.9c0d1fcda1fb@nixpkgs.nixlore.dev>
References: <509573@nixpkgs.nixlore.dev> <509573.patch.9c0d1fcda1fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509573#discussion_r3374841067
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hol/package.nix b/pkgs/by-name/ho/hol/package.nix
> @@ -1,47 +1,49 @@
> [...]
> -  inherit pname version;
> +  pname = "hol";
> +  version = "4-${versionBase}";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/hol/hol/${longVersion}/${holsubdir}.tar.gz";
> -    sha256 = "6Mc/qsEjzxGqzt6yP6x/1Tmqpwc1UDGlwV1Gl+4pMsY=";
> +    url = "https://github.com/HOL-Theorem-Prover/HOL/releases/download/${versionBase}/hol-${versionBase}.tar.gz";

Why do we not compile from source?
