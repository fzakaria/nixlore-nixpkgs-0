From: "VZstless" <VZstless@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolt: 1.86.2 -> 2.0.1, adopt
Date: Sat, 09 May 2026 16:21:23 +0000
Message-ID: <518373.rc3213420337@nixpkgs.nixlore.dev>
In-Reply-To: <518373.rc3213268794@nixpkgs.nixlore.dev>
References: <518373@nixpkgs.nixlore.dev> <518373.rc3213268794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518373#discussion_r3213420337
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dolt/package.nix b/pkgs/by-name/do/dolt/package.nix
> @@ -3,32 +3,35 @@
> [...]
> -  vendorHash = "sha256-JdpPKao8LOGzKzzLtfiYh3rUn1OLLcA7YIrztHwTLmU=";
> +  vendorHash = "sha256-SbgjbR10VTMtPyGfTw/85/dTW74nW2HUw77slXEympc=";
>    proxyVendor = true;
>    doCheck = false;
>  
>    buildInputs = [ icu ];
>  
> +  passthru.updateScript = nix-update-script { };

:thinking: 
The only thing I did is add a maintainer and update using the update script.
