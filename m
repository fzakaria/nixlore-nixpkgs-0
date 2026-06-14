From: "cbrxyz" <cbrxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp: 20260107.1 -> 20260526.0
Date: Sun, 14 Jun 2026 15:25:38 +0000
Message-ID: <528855.rc3409767916@nixpkgs.nixlore.dev>
In-Reply-To: <528855.rc3368252351@nixpkgs.nixlore.dev>
References: <528855@nixpkgs.nixlore.dev> <528855.rc3368252351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528855#discussion_r3409767916
X-GitHub-Login: cbrxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ab/abseil-cpp_202605/package.nix b/pkgs/by-name/ab/abseil-cpp_202605/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  gtest,
> +  static ? stdenv.hostPlatform.isStatic,
> +  cxxStandard ? null,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "abseil-cpp";
> +  version = "20260526.0";


fd91849
