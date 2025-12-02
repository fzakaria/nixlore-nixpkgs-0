From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hayabusa-sec: 3.3.0-unstable-2025-07-17 -> 3.7.0-unstable-2025-12-02
Date: Tue, 02 Dec 2025 10:59:22 +0000
Message-ID: <466855.rc2580678356@nixpkgs.nixlore.dev>
In-Reply-To: <466855.rc2580453709@nixpkgs.nixlore.dev>
References: <466855@nixpkgs.nixlore.dev> <466855.rc2580453709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466855#discussion_r2580678356
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hayabusa-sec/package.nix b/pkgs/by-name/ha/hayabusa-sec/package.nix
> @@ -2,27 +2,30 @@
> [...]
>    openssl,
>    rust-jemalloc-sys,
>  }:
>  
>  rustPlatform.buildRustPackage {
>    pname = "hayabusa-sec";
> -  version = "3.3.0-unstable-2025-07-17";
> +  version = "3.7.0-unstable-2025-11-22";

There is no a particular reason. Today they pushed more recent commits, so I should update the package.nix to https://github.com/Yamato-Security/hayabusa/commit/1c4f332b446f20af154257b2e9b581f7bcb4b1a2 . Btw I added the git updater in the file.
