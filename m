From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zennotes-desktop: 2.31.0 -> 2.35.0, electron 41 -> 42
Date: Fri, 21 Aug 2026 23:01:06 +0000
Message-ID: <555166.rc3834254295@nixpkgs.nixlore.dev>
In-Reply-To: <555166.rc3833212706@nixpkgs.nixlore.dev>
References: <555166@nixpkgs.nixlore.dev> <555166.rc3833212706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555166#discussion_r3834254295
X-GitHub-Login: ShowhyT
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

Try update with `nix-shell maintainers/scripts/update.nix --argstr package zennotes-desktop`. 
There a log of failed build there: 
https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/32534850081/job/96933760670#step:6:862
And there:
https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/32518099994
