From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emerge: 2.8.9 -> 3.0.8
Date: Mon, 30 Nov 2026 12:25:23 +0000
Message-ID: <589464.rc4739125126@nixpkgs.nixlore.dev>
In-Reply-To: <589464.rc4738409512@nixpkgs.nixlore.dev>
References: <589464@nixpkgs.nixlore.dev> <589464.rc4738409512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589464#discussion_r4739125126
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/emerge/default.nix b/pkgs/development/python-modules/emerge/default.nix
> @@ -133,29 +131,52 @@ buildPythonPackage (finalAttrs: {
> [...]
> +    "test_wg2"
> +  ];
> +
> +  # Cocoa VTK requires WindowServer / GPU access for OpenGL context creation
> +  __noChroot = fullTestSuite && stdenv.hostPlatform.isDarwin;
>  
> -    tests = callPackage ./tests { };
> +  passthru = {

Added it back with correct regex.
