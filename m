From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prover9: 2009-11A -> 2026-3K
Date: Wed, 22 Apr 2026 12:57:57 +0000
Message-ID: <502667.rc3124092372@nixpkgs.nixlore.dev>
In-Reply-To: <502667.r4154816281@nixpkgs.nixlore.dev>
References: <502667@nixpkgs.nixlore.dev> <502667.r4154816281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502667#discussion_r3124092372
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prover9/package.nix b/pkgs/by-name/pr/prover9/package.nix
> @@ -1,74 +1,77 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://www.cs.unm.edu/~mccune/mace4/download/LADR-2009-11A.tar.gz";
> -    hash = "sha256-wyvtWAcADAtxYcJ25Q2coK8MskjfLBr/svb8AkcbUdA=";
> +  src = fetchFromGitHub {
> +    owner = "AlgorithmicTruth";
> +    repo = "Prover9";
> +    rev = "LADR-${finalAttrs.version}";

```suggestion
    tag = "LADR-${finalAttrs.version}";
```
