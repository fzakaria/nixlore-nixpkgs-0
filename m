From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wasm-bindgen-cli_0_2_105: init and fix tuliprox build
Date: Wed, 10 Dec 2025 15:06:28 +0000
Message-ID: <468094.rc2607042694@nixpkgs.nixlore.dev>
In-Reply-To: <468094.patch.e7d19ef88b7c@nixpkgs.nixlore.dev>
References: <468094@nixpkgs.nixlore.dev> <468094.patch.e7d19ef88b7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468094#discussion_r2607042694
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuliprox/package.nix b/pkgs/by-name/tu/tuliprox/package.nix
> @@ -56,6 +56,9 @@ rustPlatform.buildRustPackage rec {
>      popd
>    '';
>  
> +  # Tests are broken in 3.2.0 version

```suggestion
  # Tests don't compile in 3.2.0
```
