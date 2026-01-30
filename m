From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.litex-boards: init 2025.12
Date: Fri, 30 Jan 2026 13:03:38 +0000
Message-ID: <480895.rc2746169567@nixpkgs.nixlore.dev>
In-Reply-To: <480895.patch.a40f61c9bbb4@nixpkgs.nixlore.dev>
References: <480895@nixpkgs.nixlore.dev> <480895.patch.a40f61c9bbb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480895#discussion_r2746169567
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythondata-cpu-vexriscv_smp/default.nix b/pkgs/development/python-modules/pythondata-cpu-vexriscv_smp/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  meta = {
> +    description = "Small footprint and configurable DRAM core";
> +    homepage = "https://github.com/litex-hub/pythondata-cpu-vexriscv_smp";
> +    maintainers = with lib.maintainers; [ RossComputerGuy ];

license is missing
