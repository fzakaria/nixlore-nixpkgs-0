From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Haskell updates: Fixing haskellPackages.smh
Date: Thu, 24 Jul 2025 10:00:40 +0000
Message-ID: <427226.rc2228058796@nixpkgs.nixlore.dev>
In-Reply-To: <427226.patch.a9cb2f8dab55@nixpkgs.nixlore.dev>
References: <427226@nixpkgs.nixlore.dev> <427226.patch.a9cb2f8dab55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427226#discussion_r2228058796
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
> @@ -5622,7 +5622,6 @@ broken-packages:
>    - smawk # failure in job https://hydra.nixos.org/build/233258699 at 2023-09-02
>    - sme # failure in job https://hydra.nixos.org/build/233208306 at 2023-09-02
>    - smerdyakov # failure in job https://hydra.nixos.org/build/233238735 at 2023-09-02
> -  - smh # failure in job https://hydra.nixos.org/build/253695707 at 2024-03-31

After removing it here, you'll also need to run `maintainers/scripts/regenerate-hackage-packges.sh --fast`, otherwise the package will not really be unbroken.
