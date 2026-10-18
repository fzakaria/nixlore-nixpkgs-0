From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various: migrate to `pkgs/by-name`
Date: Sun, 18 Oct 2026 22:02:45 +0000
Message-ID: <575712.rc4308955098@nixpkgs.nixlore.dev>
In-Reply-To: <575712.rc4308833419@nixpkgs.nixlore.dev>
References: <575712@nixpkgs.nixlore.dev> <575712.rc4308833419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575712#discussion_r4308955098
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/README.md b/pkgs/os-specific/linux/systemd/README.md
> @@ -58,7 +58,7 @@ index 0e2defb6566c..c60c1f201828 100644
>  +++ w/pkgs/top-level/all-packages.nix
>  @@ -8538,6 +8538,10 @@ with pkgs;
>  
> -   libsysprof-capture = callPackage ../by-name/sy/sysprof/capture.nix { };
> +   libsysprof-capture = callPackage ../by-name/li/libsysprof-capture/package.nix { };

Duh. Fixed.
