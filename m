From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] free5gc: init; linuxKernel.packages.linux_6_6.gtp5g: init at 0.10.2
Date: Wed, 13 May 2026 19:06:32 +0000
Message-ID: <513782.rc3236796783@nixpkgs.nixlore.dev>
In-Reply-To: <513782.patch.c39faa2315a6@nixpkgs.nixlore.dev>
References: <513782@nixpkgs.nixlore.dev> <513782.patch.c39faa2315a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513782#discussion_r3236796783
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/free5gc-amf/package.nix b/pkgs/by-name/fr/free5gc-amf/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-plUoCtHK8/cuYmPosV7ISIlqZGJZUJ4L0Fd0cWV+3zo=";
> +
> +  ldflags = [
> +    "-X github.com/free5gc/util/version.VERSION=v${finalAttrs.version}"
> +  ];
> +

```suggestion
passthru.updateScript = nix-update-script { };
```
With the amount of packages auto updates would be a good thing
