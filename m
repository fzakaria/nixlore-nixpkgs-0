From: "dwoffinden" <dwoffinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cgt-calc: 2.0.0 -> 3.0.0
Date: Wed, 04 Nov 2026 11:45:20 +0000
Message-ID: <582379.rc4467012082@nixpkgs.nixlore.dev>
In-Reply-To: <582379.rc4466490557@nixpkgs.nixlore.dev>
References: <582379@nixpkgs.nixlore.dev> <582379.rc4466490557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582379#discussion_r4467012082
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cg/cgt-calc/package.nix b/pkgs/by-name/cg/cgt-calc/package.nix
> @@ -46,6 +33,17 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> +    xlrd
> +    shtab
> +  ];
> +
> +  pythonRelaxDeps = [
> +    "pandas"
> +    "yfinance"
> +    "shtab"

Done
