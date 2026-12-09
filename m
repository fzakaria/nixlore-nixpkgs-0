From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm-sequoia: build with openssl
Date: Wed, 09 Dec 2026 11:47:37 +0000
Message-ID: <599247.rc4855970177@nixpkgs.nixlore.dev>
In-Reply-To: <599247.patch.817fd0798a4d@nixpkgs.nixlore.dev>
References: <599247@nixpkgs.nixlore.dev> <599247.patch.817fd0798a4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599247#discussion_r4855970177
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpm-sequoia/package.nix b/pkgs/by-name/rp/rpm-sequoia/package.nix
> @@ -31,7 +30,12 @@ rustPlatform.buildRustPackage rec {
>      rustPlatform.bindgenHook
>    ];
>  
> -  propagatedBuildInputs = [ nettle ];
> +  buildInputs = [ openssl ];

This too is a correct change and should have arrived in a separate commit IMO.
