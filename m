From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Heroic: fix helper programs
Date: Wed, 13 Aug 2025 11:52:41 +0000
Message-ID: <432183.rc2273154592@nixpkgs.nixlore.dev>
In-Reply-To: <432183.patch.eb430bbda108@nixpkgs.nixlore.dev>
References: <432183@nixpkgs.nixlore.dev> <432183.patch.eb430bbda108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432183#discussion_r2273154592
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comet-gog/package.nix b/pkgs/by-name/co/comet-gog/package.nix
> @@ -5,33 +5,31 @@
> [...]
>    };
>  
>    cargoHash = "sha256-K0lQuk2PBwnVlkRpYNo4Z7to/Lx2fY6RIlkgmMjvEtc=";
>  
> -  # error: linker `aarch64-linux-gnu-gcc` not found
> -  postPatch = ''
> -    rm .cargo/config.toml
> -  '';

Have you tried building on `aarch64-linux`?
This was needed for it.

(Not sure why nixpkgs review isn't building this package on non-`x86_64-linux` systems)
