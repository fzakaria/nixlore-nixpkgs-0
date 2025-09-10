From: "dflores1" <dflores1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncbi-amrfinderplus: init at 4.0.23
Date: Wed, 10 Sep 2025 10:18:13 +0000
Message-ID: <440970.rc2336280751@nixpkgs.nixlore.dev>
In-Reply-To: <440970.rc2331899268@nixpkgs.nixlore.dev>
References: <440970@nixpkgs.nixlore.dev> <440970.rc2331899268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440970#discussion_r2336280751
X-GitHub-Login: dflores1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nc/ncbi-amrfinderplus/package.nix b/pkgs/by-name/nc/ncbi-amrfinderplus/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "ncbi-amrfinderplus";
> +  version = "4.0.23";
> +
> +  src = fetchFromGitHub {
> +    owner = "ncbi";
> +    repo = "amr";
> +    rev = "amrfinder_v${version}";

Ok, I made the suggested change.
