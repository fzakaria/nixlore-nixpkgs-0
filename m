From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.chacha: drop
Date: Thu, 16 Oct 2025 10:49:23 +0000
Message-ID: <451050.rc2435439362@nixpkgs.nixlore.dev>
In-Reply-To: <451050.patch.5b7c369b6a62@nixpkgs.nixlore.dev>
References: <451050@nixpkgs.nixlore.dev> <451050.patch.5b7c369b6a62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451050#discussion_r2435439362
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -2234,6 +2232,7 @@ let
>        }
>        // lib.optionalAttrs config.allowAliases {
>          biocaml = throw "biocaml has been removed"; # 2025-06-04
> +        chacha = throw "chacha has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-11

Maybe add a comment saying that it is now vendored inside `mirage-crypto` which could be used instead?
