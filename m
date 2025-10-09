From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] viber: 23.2.0.3 -> 24.9.0.3
Date: Thu, 09 Oct 2025 05:51:14 +0000
Message-ID: <438633.rc2415638572@nixpkgs.nixlore.dev>
In-Reply-To: <438633.patch.c54604e28644@nixpkgs.nixlore.dev>
References: <438633@nixpkgs.nixlore.dev> <438633.patch.c54604e28644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438633#discussion_r2415638572
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/tslib/package.nix b/pkgs/by-name/ts/tslib/package.nix
> @@ -19,6 +19,8 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    nativeBuildInputs = [ cmake ];
>  
> +  cmakeFlags = [ (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5") ];

Can you please add a note that this is for compatibility with cmake 4?
