From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flang: init at 20.x
Date: Tue, 29 Jul 2025 11:59:51 +0000
Message-ID: <428306.rc2239573703@nixpkgs.nixlore.dev>
In-Reply-To: <428306.r3067160309@nixpkgs.nixlore.dev>
References: <428306@nixpkgs.nixlore.dev> <428306.r3067160309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428306#discussion_r2239573703
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -697,6 +697,12 @@ mapAliases {
>    firmwareLinuxNonfree = linux-firmware; # Added 2022-01-09
>    fishfight = jumpy; # Added 2022-08-03
>    fit-trackee = fittrackee; # added 2024-09-03
> +
> +  flang_16 = throw "flang_16 has been removed from nixpkgs, as Flang was only stabilized in LLVM 20."; # Added 2025-07-29
> +  flang_17 = throw "flang_17 has been removed from nixpkgs, as Flang was only stabilized in LLVM 20."; # Added 2025-07-29
> +  flang_18 = throw "flang_18 has been removed from nixpkgs, as Flang was only stabilized in LLVM 20."; # Added 2025-07-29
> +  flang_19 = throw "flang_19 has been removed from nixpkgs, as Flang was only stabilized in LLVM 20."; # Added 2025-07-29

These don't make sense.  They haven't been "removed from nixpkgs", because they were never added.  We don't need aliases for packages that never existed.
