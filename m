From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: add readme
Date: Thu, 04 Jun 2026 07:19:24 +0000
Message-ID: <527771.rc3354202992@nixpkgs.nixlore.dev>
In-Reply-To: <527771.patch.dc6f2c134f1f@nixpkgs.nixlore.dev>
References: <527771@nixpkgs.nixlore.dev> <527771.patch.dc6f2c134f1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527771#discussion_r3354202992
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/README.md b/pkgs/os-specific/linux/systemd/README.md
> @@ -0,0 +1,83 @@
> [...]
> +index 0e2defb6566c..c60c1f201828 100644
> +--- i/pkgs/top-level/all-packages.nix
> ++++ w/pkgs/top-level/all-packages.nix
> +@@ -8538,6 +8538,10 @@ with pkgs;
> +
> +   libsysprof-capture = callPackage ../development/tools/profiling/sysprof/capture.nix { };
> +
> ++  systemdTest = callPackage ../../../systemd-261/pkgs/os-specific/linux/systemd {

This depends on the name of the worktree.
