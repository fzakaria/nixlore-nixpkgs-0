From: "dyegoaurelio" <dyegoaurelio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veloren: fix build
Date: Fri, 21 Nov 2025 15:22:59 +0000
Message-ID: <463209.rc2550116910@nixpkgs.nixlore.dev>
In-Reply-To: <463209.rc2545643445@nixpkgs.nixlore.dev>
References: <463209@nixpkgs.nixlore.dev> <463209.rc2545643445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463209#discussion_r2550116910
X-GitHub-Login: dyegoaurelio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veloren/package.nix b/pkgs/by-name/ve/veloren/package.nix
> @@ -16,33 +16,30 @@
> [...]
> -  rev = "a1be5a7bece7af43ebd76910eb0020c1cf3c0798";
> -in
> -
> -rustPlatform.buildRustPackage {
> -  pname = "veloren";
> -  inherit version;
> +  # https://gitlab.com/api/v4/projects/10174980/repository/tags/nightly
> +  version = "0-unstable-2025-11-16";

Got it. I'm not that familiar with rust, so I wasn't aware that future build problems were expected here.

I'll close my pr. Maybe this could be applied if/when they release a new tagged version
