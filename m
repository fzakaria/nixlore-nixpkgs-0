From: "i-love-lean" <i-love-lean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lean4: 4.30.0 -> 4.33.0
Date: Sat, 15 Aug 2026 23:44:01 +0000
Message-ID: <545312.rc3790523815@nixpkgs.nixlore.dev>
In-Reply-To: <545312.patch.890d0fe013fc@nixpkgs.nixlore.dev>
References: <545312@nixpkgs.nixlore.dev> <545312.patch.890d0fe013fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545312#discussion_r3790523815
X-GitHub-Login: i-love-lean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lean-modules/aesop/default.nix b/pkgs/development/lean-modules/aesop/default.nix
> @@ -8,13 +8,13 @@
>  buildLakePackage {
>    pname = "lean4-aesop";
>    # nixpkgs-update: no auto update
> -  version = "4.30.0";
> +  version = "4.32.0-unstable-2026-07-13";

All the other Lean packages also need to be bumped to 4.33.0, which you can do with the `pkgs/development/lean-modules/update.sh` script.
