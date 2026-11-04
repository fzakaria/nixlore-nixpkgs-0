From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.opendal: 0.46.0 -> 0.47.12
Date: Wed, 04 Nov 2026 23:33:02 +0000
Message-ID: <567447.rc4474695470@nixpkgs.nixlore.dev>
In-Reply-To: <567447.patch.9cb1d67afa75@nixpkgs.nixlore.dev>
References: <567447@nixpkgs.nixlore.dev> <567447.patch.9cb1d67afa75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567447#discussion_r4474695470
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opendal/default.nix b/pkgs/development/python-modules/opendal/default.nix
> @@ -11,14 +11,14 @@
> [...]
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "apache";
>      repo = "opendal";
> -    tag = "v${finalAttrs.version}";
> -    hash = "sha256-OQGpz6o4R0Yp+1vAgFtik/l7wvHwJNcB1BhZLk+BFPg=";
> +    tag = "v0.59.5";

Please add a comment to explain the reason for this unusual discrepancy.
