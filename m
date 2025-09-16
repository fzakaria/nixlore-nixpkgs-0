From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncbi-amrfinderplus: init at 4.0.23
Date: Tue, 16 Sep 2025 19:00:49 +0000
Message-ID: <440970.rc2353387958@nixpkgs.nixlore.dev>
In-Reply-To: <440970.rc2347791900@nixpkgs.nixlore.dev>
References: <440970@nixpkgs.nixlore.dev> <440970.rc2347791900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440970#discussion_r2353387958
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nc/ncbi-amrfinderplus/package.nix b/pkgs/by-name/nc/ncbi-amrfinderplus/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  lib,
> +  makeWrapper,
> +  stdenv,
> +  versionCheckHook,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "ncbi-amrfinderplus";

Fair enough, that's a good enough reason
