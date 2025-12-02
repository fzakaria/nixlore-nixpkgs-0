From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hayabusa-sec: 3.3.0-unstable-2025-07-17 -> 3.7.0-unstable-2025-12-02
Date: Tue, 02 Dec 2025 12:47:24 +0000
Message-ID: <466855.rc2581022277@nixpkgs.nixlore.dev>
In-Reply-To: <466855.rc2580453709@nixpkgs.nixlore.dev>
References: <466855@nixpkgs.nixlore.dev> <466855.rc2580453709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466855#discussion_r2581022277
X-GitHub-Login: Aleksanaa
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

Not in favor of using latest commit instead of release here. I can't find a rule for that, but I guess this is probably common sense to packagers. Leaving it for others to decide.
