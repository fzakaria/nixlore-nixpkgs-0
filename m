From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextflow: 25.10.2 -> 26.04.4
Date: Fri, 26 Jun 2026 18:11:37 +0000
Message-ID: <535746.rc3483285818@nixpkgs.nixlore.dev>
In-Reply-To: <535746.patch.f35bb608fbc4@nixpkgs.nixlore.dev>
References: <535746@nixpkgs.nixlore.dev> <535746.patch.f35bb608fbc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535746#discussion_r3483285818
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nextflow/package.nix b/pkgs/by-name/ne/nextflow/package.nix
> @@ -20,13 +20,13 @@ let
> [...]
> +  version = "26.04.4";
>  
>    src = fetchFromGitHub {
>      owner = "nextflow-io";
>      repo = "nextflow";
> -    rev = "c03082c9b816774c799660d22c2b56d72218fddc";
> -    hash = "sha256-k8B393GOsU1gs+ZS5x3VZUmz+n8lH8/cmXkpzU301lY=";
> +    rev = "5b1659e65761970d68d988613458a2e58583d203";

```suggestion
    tag = "v${finalAttrs.version}";
```
This isn't a problem with your changes, but it might not hurt to switch to this pattern while we're here (nitpick).
