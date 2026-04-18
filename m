From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jarl: 0.4.0 -> 0.5.0
Date: Sat, 18 Apr 2026 20:54:45 +0000
Message-ID: <511219.rc3105821915@nixpkgs.nixlore.dev>
In-Reply-To: <511219.patch.52f9ed1028ea@nixpkgs.nixlore.dev>
References: <511219@nixpkgs.nixlore.dev> <511219.patch.52f9ed1028ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511219#discussion_r3105821915
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jarl/package.nix b/pkgs/by-name/ja/jarl/package.nix
> @@ -36,6 +37,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      # "--test integration_tests"
>    ];
>  
> +  nativeBuildInputs = [ git ];

Thanks for your first PR 🎆 the nativebuildinputs section should come before the tests. (probably after the cargohash section) Otherwise all good!
