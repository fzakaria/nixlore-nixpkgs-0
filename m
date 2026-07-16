From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-rs: fix build with LLVM 21
Date: Thu, 16 Jul 2026 19:00:55 +0000
Message-ID: <541607.rc3598176562@nixpkgs.nixlore.dev>
In-Reply-To: <541607.rc3581441408@nixpkgs.nixlore.dev>
References: <541607@nixpkgs.nixlore.dev> <541607.rc3581441408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541607#discussion_r3598176562
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mistral-rs/package.nix b/pkgs/by-name/mi/mistral-rs/package.nix
> @@ -34,6 +34,7 @@
>  
>  let
>    inherit (stdenv) hostPlatform;
> +  rustc = rustPlatform.callPackage ({ rustc }: rustc) { };

Ok, good to know!
