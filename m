From: "DerGrumpf" <DerGrumpf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pumpkin: init at 0-unstable-2026-07-25; nixos/pumpkin: init module
Date: Thu, 30 Jul 2026 14:26:26 +0000
Message-ID: <545183.rc3683518304@nixpkgs.nixlore.dev>
In-Reply-To: <545183.rc3679220221@nixpkgs.nixlore.dev>
References: <545183@nixpkgs.nixlore.dev> <545183.rc3679220221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545183#discussion_r3683518304
X-GitHub-Login: DerGrumpf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pumpkin-mc/package.nix b/pkgs/by-name/pu/pumpkin-mc/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  fetchFromGitHub,
> +  nix-update-script,
> +  nixosTests,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "pumpkin-mc";
> +  version = "nightly-unstable-2026-07-25";

yes ive fixed it
