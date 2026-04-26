From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hol: k.14 -> 4-trindemossen-2
Date: Sun, 26 Apr 2026 20:24:35 +0000
Message-ID: <509573.rc3144107021@nixpkgs.nixlore.dev>
In-Reply-To: <509573.patch.9c0d1fcda1fb@nixpkgs.nixlore.dev>
References: <509573@nixpkgs.nixlore.dev> <509573.patch.9c0d1fcda1fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509573#discussion_r3144107021
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hol/package.nix b/pkgs/by-name/ho/hol/package.nix
> @@ -1,47 +1,53 @@
> [...]
>  
>  stdenv.mkDerivation {
>    inherit pname version;
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/hol/hol/${longVersion}/${holsubdir}.tar.gz";
> -    sha256 = "6Mc/qsEjzxGqzt6yP6x/1Tmqpwc1UDGlwV1Gl+4pMsY=";
> +    url = "https://github.com/HOL-Theorem-Prover/HOL/releases/download/${versionBase}/${pname}-${versionBase}.tar.gz";

```suggestion
    url = "https://github.com/HOL-Theorem-Prover/HOL/releases/download/${versionBase}/hol-${versionBase}.tar.gz";
```
