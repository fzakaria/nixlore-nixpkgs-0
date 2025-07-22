From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add melange-json-native 2.0.0
Date: Tue, 22 Jul 2025 17:00:47 +0000
Message-ID: <427482.rc2223247785@nixpkgs.nixlore.dev>
In-Reply-To: <427482.rc2223046044@nixpkgs.nixlore.dev>
References: <427482@nixpkgs.nixlore.dev> <427482.rc2223046044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427482#discussion_r2223247785
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/melange-json/default.nix b/pkgs/development/ocaml-modules/melange-json/default.nix
> @@ -23,6 +23,7 @@ buildDunePackage rec {
>      yojson
>      ppxlib
>    ];
> +  doCheck = false; # Fails due to missing "melange-jest", which in turn fails in command "npx jest"

Indeed, the check is already disabled. This line just makes this more explicit, and explains why it is not set to `true`.
