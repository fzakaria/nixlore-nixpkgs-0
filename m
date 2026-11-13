From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages.cccl: build from source
Date: Fri, 13 Nov 2026 02:28:37 +0000
Message-ID: <587421.rc4558977526@nixpkgs.nixlore.dev>
In-Reply-To: <587421.patch.a5b0696e317d@nixpkgs.nixlore.dev>
References: <587421@nixpkgs.nixlore.dev> <587421.patch.a5b0696e317d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587421#discussion_r4558977526
X-GitHub-Login: 81reap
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

@ConnorBaker @GaetanLepage I added yall as default members of the cuda team, feel free to expand
