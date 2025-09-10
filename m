From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: add wrapper helper
Date: Wed, 10 Sep 2025 15:55:49 +0000
Message-ID: <438728.rc2337215623@nixpkgs.nixlore.dev>
In-Reply-To: <438728.patch.084df7a420e6@nixpkgs.nixlore.dev>
References: <438728@nixpkgs.nixlore.dev> <438728.patch.084df7a420e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438728#discussion_r2337215623
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/television/package.nix b/pkgs/by-name/te/television/package.nix
> @@ -1,43 +1,75 @@
> [...]
> -  '';
> +  cargoHash = "sha256-kb2v4uVQy7m3JVnazbtPjgYyal0mBu97X1ivg4L7wxg=";
>  
>    # TODO(@getchoo): Investigate selectively disabling some tests, or fixing them
>    # https://github.com/NixOS/nixpkgs/pull/423662#issuecomment-3156362941
>    doCheck = false;
>  
> +  # TODO: Add nushell completion once #428168 hits unstable

That is already on nixos-unstable-small, so you can use it.
