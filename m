From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lovr: init 0.18.0.
Date: Mon, 23 Mar 2026 08:20:53 +0000
Message-ID: <502466.rc2973521350@nixpkgs.nixlore.dev>
In-Reply-To: <502466.patch.c49eca2c55b3@nixpkgs.nixlore.dev>
References: <502466@nixpkgs.nixlore.dev> <502466.patch.c49eca2c55b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502466#discussion_r2973521350
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lovr/package.nix b/pkgs/by-name/lo/lovr/package.nix
> @@ -0,0 +1,148 @@
> [...]
> +gcc14Stdenv.mkDerivation rec {
> +  pname = "lovr";
> +  version = "0.18.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "bjornbytes";
> +    repo = "lovr";
> +    rev = "v${version}";

Use finalAttrs
