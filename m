From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pg_jsonschema: init at 0.3.4
Date: Tue, 01 Dec 2026 08:12:39 +0000
Message-ID: <595493.rc4751044715@nixpkgs.nixlore.dev>
In-Reply-To: <595493.patch.408f22f244dc@nixpkgs.nixlore.dev>
References: <595493@nixpkgs.nixlore.dev> <595493.patch.408f22f244dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595493#discussion_r4751044715
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-pgrx/default.nix b/pkgs/development/tools/rust/cargo-pgrx/default.nix
> @@ -37,6 +38,10 @@ let
>          zstd
>        ];
>  
> +      nativeCheckInputs = lib.optionals (lib.versionAtLeast version "0.20") [
> +        git
> +      ];

Does `gitMinimal` suffice?
