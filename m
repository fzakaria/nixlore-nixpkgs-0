From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] models-dev: 0-unstable-2025-09-06 -> 0-unstable-2025-09-19
Date: Fri, 19 Sep 2025 17:45:34 +0000
Message-ID: <444230.rc2363910238@nixpkgs.nixlore.dev>
In-Reply-To: <444230.patch.593150050996@nixpkgs.nixlore.dev>
References: <444230@nixpkgs.nixlore.dev> <444230.patch.593150050996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444230#discussion_r2363910238
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
> @@ -9,20 +9,16 @@
> [...]
>  let
>    models-dev-node-modules-hash = {
> -    "aarch64-darwin" = "sha256-IM88XPfttZouN2DEtnWJmbdRxBs8wN7AZ1T28INJlBY=";
> -    "aarch64-linux" = "sha256-brjdEEYBJ1R5pIkIHyOOmVieTJ0yUJEgxs7MtbzcKXo=";
> -    "x86_64-darwin" = "sha256-aGUWZwySmo0ojOBF/PioZ2wp4NRwYyoaJuytzeGYjck=";
> -    "x86_64-linux" = "sha256-Uajwvce9EO1UwmpkGrViOrxlm2R/VnnMK8WAiOiQOhY=";
>    };
>  in

You can drop the entire `let in` block now, right?
