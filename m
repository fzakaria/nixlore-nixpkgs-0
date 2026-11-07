From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/55] treewide: use cacert setup hook
Date: Sat, 07 Nov 2026 02:44:02 +0000
Message-ID: <582104.rc4499682725@nixpkgs.nixlore.dev>
In-Reply-To: <582104.rc4499258837@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev> <582104.rc4499258837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104#discussion_r4499682725
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotifast/package.nix b/pkgs/by-name/sp/spotifast/package.nix
> @@ -75,7 +70,7 @@ rustPlatform.buildRustPackage rec {
>      icnsify
>    ];
>  
> -  nativeCheckInputs = lib.optionals stdenv.hostPlatform.isLinux [ dbus ];
> +  nativeCheckInputs = [ cacert ] lib.optionals stdenv.hostPlatform.isLinux [ dbus ];

my bad, done
