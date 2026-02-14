From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rqbit: Add versionCheckHook and tests
Date: Sat, 14 Feb 2026 09:47:28 +0000
Message-ID: <490240.rc2807295458@nixpkgs.nixlore.dev>
In-Reply-To: <490240.rc2806966262@nixpkgs.nixlore.dev>
References: <490240@nixpkgs.nixlore.dev> <490240.rc2806966262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490240#discussion_r2807295458
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rq/rqbit/package.nix b/pkgs/by-name/rq/rqbit/package.nix
> @@ -61,7 +62,7 @@ rustPlatform.buildRustPackage {
>      rm crates/librqbit/build.rs
>    '';
>  
> -  doCheck = false;
> +  doCheck = true;

Just removing this as the tests are run by default anyway.
