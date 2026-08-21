From: "justkrysteq" <justkrysteq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zennotes-desktop: 2.31.0 -> 2.35.0, electron 41 -> 42
Date: Fri, 21 Aug 2026 19:57:47 +0000
Message-ID: <555166.rc3833272064@nixpkgs.nixlore.dev>
In-Reply-To: <555166.rc3833212706@nixpkgs.nixlore.dev>
References: <555166@nixpkgs.nixlore.dev> <555166.rc3833212706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555166#discussion_r3833272064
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

I don't get how that's the case. The package works for me and this is my output from `nix-prefetch-github`:
```
$ nix-prefetch-github ZenNotes zennotes --rev "v2.35.0"                
{
    "owner": "ZenNotes",
    "repo": "zennotes",
    "rev": "7af2cd08cbe21fd7a530bf1519e9143de5a656f0",
    "hash": "sha256-RlECHZrNTa5GkX99naX//lUD8zQmeaEQPVmGgaYJE6Y="
}
```
