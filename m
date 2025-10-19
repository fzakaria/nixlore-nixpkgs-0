From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clementine, qjson, liblastfm: fix build failure with cmake 4
Date: Sun, 19 Oct 2025 07:10:33 +0000
Message-ID: <452435.rc2442797577@nixpkgs.nixlore.dev>
In-Reply-To: <452435.patch.1dfb24cf6c47@nixpkgs.nixlore.dev>
References: <452435@nixpkgs.nixlore.dev> <452435.patch.1dfb24cf6c47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452435#discussion_r2442797577
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/liblastfm/default.nix b/pkgs/development/libraries/liblastfm/default.nix
> @@ -30,6 +30,14 @@ stdenv.mkDerivation {
>      })
>    ];
>  
> +  # CMake 2.8.6 is deprecated and no longer supported by CMake > 4

`liblastfm` is dead upstream, so makes sense to just substitute and be done with it.
