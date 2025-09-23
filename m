From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce NVIDIA(Mellanox) firmware and infiniband management tooling
Date: Tue, 23 Sep 2025 19:10:31 +0000
Message-ID: <440834.rc2373224165@nixpkgs.nixlore.dev>
In-Reply-To: <440834.patch.88298dc1c649@nixpkgs.nixlore.dev>
References: <440834@nixpkgs.nixlore.dev> <440834.patch.88298dc1c649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440834#discussion_r2373224165
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mft/default.nix b/pkgs/os-specific/linux/mft/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +      runHook postInstall
> +    '';
> +
> +  meta = {
> +    homepage = "https://network.nvidia.com/products/adapter-software/firmware-tools";
> +    description = "NVIDIA Firmware Tools, kernel package (mst_pci & mst_pciconf)";
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    license = lib.licenses.unfree;

There's no source code at all?  How is this not a GPL violation?  Which kernel versions is this expected to work with, given there's no stable KBI?
