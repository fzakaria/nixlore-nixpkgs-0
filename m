From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.gendarme: init at 0.6; init encoders
Date: Thu, 29 Jan 2026 13:49:51 +0000
Message-ID: <484748.rc2741750928@nixpkgs.nixlore.dev>
In-Reply-To: <484748.rc2741470128@nixpkgs.nixlore.dev>
References: <484748@nixpkgs.nixlore.dev> <484748.rc2741470128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484748#discussion_r2741750928
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -702,6 +702,18 @@ let
>  
>          gendarme = callPackage ../development/ocaml-modules/gendarme { };
>  
> +        gendarme-csv = callPackage ../development/ocaml-modules/gendarme-csv { };

How about [this](https://github.com/NixOS/nixpkgs/pull/484748/commits/ba40595a7569d5db74d4c9767e4a01f745371a28)? I can also make a `gendarmeEncoders` attrs and avoid calling each individual one altogether.
