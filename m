From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Sun, 14 Sep 2025 22:30:37 +0000
Message-ID: <427944.rc2347616281@nixpkgs.nixlore.dev>
In-Reply-To: <427944.patch.b592c8b91213@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev> <427944.patch.b592c8b91213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#discussion_r2347616281
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/composable_kernel/base.nix b/pkgs/development/rocm-modules/6/composable_kernel/base.nix
> @@ -32,16 +32,18 @@
> [...]
>      exit 1
>    '';
>  
>    pname = "composable_kernel_base";
> -  # Picked this version over 6.3 because much easier to get to build
> -  # and it matches the version torch 2.6 wants
> -  version = "6.4.0-unstable-2024-12-20";
> +  version = "6.4-unstable-20250522";

Needs dashes in the date.
