From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add MDIO tools and netlink out-of-tree kernel module
Date: Thu, 30 Oct 2025 17:01:18 +0000
Message-ID: <456896.rc2478865971@nixpkgs.nixlore.dev>
In-Reply-To: <456896.rc2477846905@nixpkgs.nixlore.dev>
References: <456896@nixpkgs.nixlore.dev> <456896.rc2477846905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456896#discussion_r2478865971
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mdio-netlink/default.nix b/pkgs/os-specific/linux/mdio-netlink/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  version = mdio-tools.version;
> +
> +  src = mdio-tools.src;
> +  sourceRoot = "source/kernel";
> +
> +  nativeBuildInputs = kernel.moduleBuildDependencies;
> +
> +  hardeningDisable = [ "pic" ];

It was indeed not needed, thanks!
