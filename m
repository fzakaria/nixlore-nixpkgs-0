From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce NVIDIA(Mellanox) firmware and infiniband management tooling
Date: Fri, 12 Sep 2025 07:25:45 +0000
Message-ID: <440834.rc2343259040@nixpkgs.nixlore.dev>
In-Reply-To: <440834.patch.88298dc1c649@nixpkgs.nixlore.dev>
References: <440834@nixpkgs.nixlore.dev> <440834.patch.88298dc1c649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440834#discussion_r2343259040
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mft/default.nix b/pkgs/os-specific/linux/mft/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +      xz -f ${destDir}/mst_pciconf.ko
> +      mv ./mst_backward_compatibility/mst_pci/mst_pci.ko ${destDir}/.
> +      xz -f ${destDir}/mst_pci.ko
> +
> +      runHook postInstall
> +    '';
> +
> +  meta = with lib; {

Same with lib;
