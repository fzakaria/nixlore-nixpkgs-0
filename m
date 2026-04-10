From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-sieve: 0.11 -> 1.0.0
Date: Fri, 10 Apr 2026 21:43:22 +0000
Message-ID: <507870.rc3066877360@nixpkgs.nixlore.dev>
In-Reply-To: <507870.patch.d9e8b605786b@nixpkgs.nixlore.dev>
References: <507870@nixpkgs.nixlore.dev> <507870.patch.d9e8b605786b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507870#discussion_r3066877360
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/check-sieve/package.nix b/pkgs/by-name/ch/check-sieve/package.nix
> @@ -28,8 +28,6 @@ stdenv.mkDerivation (finalAttrs: {
>      (python3.withPackages (p: [ p.setuptools ]))
>    ];
>  
> -  # https://github.com/dburkart/check-sieve/issues/67
> -  # Remove after the next (>0.10) release
>    env.NIX_CFLAGS_COMPILE = "-Wno-error=unused-result";

is leaving this intentional?
