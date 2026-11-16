From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.joblib: 1.5.3 -> 1.6.0
Date: Mon, 16 Nov 2026 12:32:26 +0000
Message-ID: <588941.rc4585747065@nixpkgs.nixlore.dev>
In-Reply-To: <588941.patch.0135387f4a67@nixpkgs.nixlore.dev>
References: <588941@nixpkgs.nixlore.dev> <588941.patch.0135387f4a67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588941#discussion_r4585747065
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/joblib/default.nix b/pkgs/development/python-modules/joblib/default.nix
> @@ -69,10 +76,11 @@ buildPythonPackage rec {
> [...]
> -    changelog = "https://github.com/joblib/joblib/releases/tag/${version}";
> +    changelog = "https://github.com/joblib/joblib/releases/tag/${finalAttrs.version}";
>      description = "Lightweight pipelining: using Python functions as pipeline jobs";
>      homepage = "https://joblib.readthedocs.io/";
>      license = lib.licenses.bsd3;
> -    maintainers = [ ];
> +    maintainers = [
> +    ];

formatting is breaked here (in the first commit)
