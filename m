From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages.cccl: build from source
Date: Fri, 13 Nov 2026 19:51:49 +0000
Message-ID: <587421.rc4567915735@nixpkgs.nixlore.dev>
In-Reply-To: <587421.rc4558977526@nixpkgs.nixlore.dev>
References: <587421@nixpkgs.nixlore.dev> <587421.rc4558977526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587421#discussion_r4567915735
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/cccl/package.nix b/pkgs/development/cuda-modules/packages/cccl/package.nix
> @@ -75,6 +70,26 @@ buildRedist {
> [...]
> +      "aarch64-linux"
> +      "x86_64-linux"
> +    ];
> +    maintainers = with lib.maintainers; [
> +      GaetanLepage
> +      connorbaker
> +    ];
> +    teams = [ lib.teams.cuda ];

yes, thanks!
