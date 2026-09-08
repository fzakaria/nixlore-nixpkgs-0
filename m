From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceres-solver: cleanup, fix cuda build
Date: Tue, 08 Sep 2026 07:00:36 +0000
Message-ID: <561033.rc3955188063@nixpkgs.nixlore.dev>
In-Reply-To: <561033.rc3955182708@nixpkgs.nixlore.dev>
References: <561033@nixpkgs.nixlore.dev> <561033.rc3955182708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561033#discussion_r3955188063
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceres-solver/package.nix b/pkgs/by-name/ce/ceres-solver/package.nix
> @@ -1,47 +1,95 @@
> [...]
>    metis,
> -  runTests ? false,
> +  suitesparse,
> +
> +  # passthru
> +  nix-update-script,
> +
>    enableStatic ? stdenv.hostPlatform.isStatic,

Which thing might be a potential problem? (GitHub UI is not great).
