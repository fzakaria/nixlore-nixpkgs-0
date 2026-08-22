From: "justkrysteq" <justkrysteq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zennotes-desktop: 2.31.0 -> 2.35.0, electron 41 -> 42
Date: Sat, 22 Aug 2026 03:07:54 +0000
Message-ID: <555166.rc3834925408@nixpkgs.nixlore.dev>
In-Reply-To: <555166.rc3833212706@nixpkgs.nixlore.dev>
References: <555166@nixpkgs.nixlore.dev> <555166.rc3833212706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555166#discussion_r3834925408
X-GitHub-Login: justkrysteq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zennotes-desktop/package.nix b/pkgs/by-name/ze/zennotes-desktop/package.nix
> @@ -13,14 +13,14 @@
> [...]
> +  npmDepsHash = "sha256-N2boTCIA+Ca//mEVAhTeiI33GPY8NEPCBdK2xdWKl9I=";
>  
>    src = fetchFromGitHub {
>      owner = "ZenNotes";
>      repo = "zennotes";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-iptW9Pplvh8hGZcEXGAm1oC1y/5NOefbjHlYrft443o=";
> +    hash = "sha256-RlECHZrNTa5GkX99naX//lUD8zQmeaEQPVmGgaYJE6Y=";

Yeah, I get the same hash as you do now, quite weird that this happens. I did this update manually, that's why I used `nix-prefetch-github` and the package built with no issues. I've never had this kind of issue before. I have also tested with a fake hash to check which hash it produces and it is the one you provided. Thanks for pointing this out :)
