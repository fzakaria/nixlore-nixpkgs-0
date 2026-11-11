From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.arelle-release: rename from arelle, fix metadata check; python3Packages.arelle-headless: drop
Date: Wed, 11 Nov 2026 21:24:07 +0000
Message-ID: <586694.rc4543348840@nixpkgs.nixlore.dev>
In-Reply-To: <586694.rc4542914628@nixpkgs.nixlore.dev>
References: <586694@nixpkgs.nixlore.dev> <586694.rc4542914628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586694#discussion_r4543348840
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arelle-release/default.nix b/pkgs/development/python-modules/arelle-release/default.nix
> @@ -156,6 +159,12 @@ buildPythonPackage (finalAttrs: {
>      "tests/unit_tests/arelle/test_import.py"
>    ];
>  
> +  passthru = {
> +    tests = {
> +      build-headless = arelle.override { gui = false; };

Alright
