From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.torchao, python3Packages.torchtune: disable tests that fail on darwin, adopt
Date: Wed, 24 Dec 2025 09:17:45 +0000
Message-ID: <471546.rc2645225561@nixpkgs.nixlore.dev>
In-Reply-To: <471546.rc2644464924@nixpkgs.nixlore.dev>
References: <471546@nixpkgs.nixlore.dev> <471546.rc2644464924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471546#discussion_r2645225561
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchao/default.nix b/pkgs/development/python-modules/torchao/default.nix
> @@ -176,8 +176,7 @@ buildPythonPackage rec {
>      "test_precompute_bitnet_scale"
>      "test_qlora_fsdp2"
>      "test_uneven_shard"
> -  ]
> -  ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [

Oh right. Sorry, my bad.
