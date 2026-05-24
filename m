From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] account-utils: init at 1.3.0, nixos/account-utils: init
Date: Sun, 24 May 2026 21:20:32 +0000
Message-ID: <453557.rc3295319857@nixpkgs.nixlore.dev>
In-Reply-To: <453557.rc3295226369@nixpkgs.nixlore.dev>
References: <453557@nixpkgs.nixlore.dev> <453557.rc3295226369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453557#discussion_r3295319857
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/login-nosuid.nix b/nixos/tests/login-nosuid.nix
> @@ -0,0 +1,95 @@
> [...]
> +  };
> +
> +  node.pkgsReadOnly = false;
> +
> +  nodes.machine =
> +    { pkgs, lib, ... }:
> +    {
> +      boot.kernelPackages = lib.mkIf latestKernel pkgs.linuxPackages_latest;

True, i remember hunting a weird polkit bug with cachy kernels and this was my sandbox, seems i forgot i had this... Will remove
