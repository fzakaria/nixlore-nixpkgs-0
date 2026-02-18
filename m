From: "dstremur" <dstremur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prpll: init at 0.15
Date: Wed, 18 Feb 2026 22:21:31 +0000
Message-ID: <491543.rc2824738606@nixpkgs.nixlore.dev>
In-Reply-To: <491543.rc2824594188@nixpkgs.nixlore.dev>
References: <491543@nixpkgs.nixlore.dev> <491543.rc2824594188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491543#discussion_r2824738606
X-GitHub-Login: dstremur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prpll/package.nix b/pkgs/by-name/pr/prpll/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "prpll";
> +  version = "0.15";
> +
> +  src = fetchFromGitHub {
> +    owner = "preda";
> +    repo = "gpuowl";
> +    tag = "v/prpll/${finalAttrs.version}";

Yeah it's weird as hell
https://github.com/preda/gpuowl/archive/refs/tags/v/prpll/0.15.tar.gz
