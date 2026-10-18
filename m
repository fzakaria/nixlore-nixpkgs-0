From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various: migrate to `pkgs/by-name`
Date: Sun, 18 Oct 2026 21:29:04 +0000
Message-ID: <575712.rc4308833419@nixpkgs.nixlore.dev>
In-Reply-To: <575712.patch.b0d011a5c31f@nixpkgs.nixlore.dev>
References: <575712@nixpkgs.nixlore.dev> <575712.patch.b0d011a5c31f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575712#discussion_r4308833419
X-GitHub-Login: PerchunPak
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

Actually, shouldn't this be removed from this file? We removed these lines from `all-packages.nix`
