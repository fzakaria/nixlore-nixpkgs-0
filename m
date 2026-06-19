From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart: 0.15.5 -> 0.16.10
Date: Fri, 19 Jun 2026 15:11:10 +0000
Message-ID: <531887.rc3443302988@nixpkgs.nixlore.dev>
In-Reply-To: <531887.rc3440900284@nixpkgs.nixlore.dev>
References: <531887@nixpkgs.nixlore.dev> <531887.rc3440900284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531887#discussion_r3443302988
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart_0_16/package.nix b/pkgs/by-name/st/stalwart_0_16/package.nix
> @@ -0,0 +1,300 @@
> [...]
> +  '';
> +
> +  passthru = {
> +    inherit rocksdb; # make used rocksdb version available (e.g., for backup scripts)
> +    webui = callPackage ./webui.nix { };
> +    spam-filter = callPackage ./spam-filter.nix { };
> +    updateScript = nix-update-script { };
> +    tests.stalwart = nixosTests.stalwart;

I forgot to remove, will fix later. It will be added back when services.stalwart is updated to be compatible with 0.16.x
