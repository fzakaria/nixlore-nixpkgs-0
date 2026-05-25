From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuse2: drop
Date: Mon, 25 May 2026 17:57:46 +0000
Message-ID: <521536.rc3299410470@nixpkgs.nixlore.dev>
In-Reply-To: <521536.rc3299356439@nixpkgs.nixlore.dev>
References: <521536@nixpkgs.nixlore.dev> <521536.rc3299356439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521536#discussion_r3299410470
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swtpm/package.nix b/pkgs/by-name/sw/swtpm/package.nix
> @@ -27,20 +28,28 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "swtpm";
> -  version = "0.10.1";
> +  version = "0.10.1-unstable-05-06-2026"; # fuse3 support, switch to openssl, but does not yet require libtpms >= 0.11

my fault, i have no clue what the hell i was drinking when writing this. Someone should make an investigation into hallucinogenic effects of club mate or something, idk
