From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.iserv-proxy: fix on GHC 9.6
Date: Sun, 08 Feb 2026 11:24:32 +0000
Message-ID: <488080.rc2779157123@nixpkgs.nixlore.dev>
In-Reply-To: <488080.r3769651849@nixpkgs.nixlore.dev>
References: <488080@nixpkgs.nixlore.dev> <488080.r3769651849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488080#discussion_r2779157123
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
> @@ -3710,7 +3710,6 @@ broken-packages:
>    - libgit # failure in job https://hydra.nixos.org/build/252729283 at 2024-03-16
>    - libhbb # failure in job https://hydra.nixos.org/build/233232186 at 2023-09-02
>    - libinfluxdb # failure in job https://hydra.nixos.org/build/233199457 at 2023-09-02
> -  - libiserv # failure in job https://hydra.nixos.org/build/307520003 at 2025-09-19

This will get reverted as it doesn't build with non 9.6.*.
