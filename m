From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce NVIDIA(Mellanox) firmware and infiniband management tooling
Date: Fri, 12 Sep 2025 07:23:43 +0000
Message-ID: <440834.rc2343254754@nixpkgs.nixlore.dev>
In-Reply-To: <440834.patch.2ba161a195c4@nixpkgs.nixlore.dev>
References: <440834@nixpkgs.nixlore.dev> <440834.patch.2ba161a195c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440834#discussion_r2343254754
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ib/ib-mgmt/package.nix b/pkgs/by-name/ib/ib-mgmt/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +    '';
> +
> +  meta = with lib; {
> +    homepage = "https://network.nvidia.com/products/adapter-software/infiniband-management-and-monitoring-tools";
> +    description = "NVIDIA InfiniBand Management Tools";
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    license = licenses.unfree;
> +    maintainers = with maintainers; [ edwtjo ];

```suggestion
  meta = {
    homepage = "https://network.nvidia.com/products/adapter-software/infiniband-management-and-monitoring-tools";
    description = "NVIDIA InfiniBand Management Tools";
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    license = lib.licenses.unfree;
    maintainers = with lib.maintainers; [ edwtjo ];
```
