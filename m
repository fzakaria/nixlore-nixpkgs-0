From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.triton: 3.5.1 -> 3.6.0; python3Packages.torch: 2.9.1 -> 2.10.0
Date: Fri, 13 Feb 2026 22:08:54 +0000
Message-ID: <484881.c3899794568@nixpkgs.nixlore.dev>
In-Reply-To: <484881@nixpkgs.nixlore.dev>
References: <484881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484881#issuecomment-3899794568
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @zeuner Unfortunately, `git-unroll` fails on this release:
>
> ```
> ❮ ./result 2.10.0 > pkgs/development/python-modules/torch/source/src.nix
> Loading required package: processx
> Loading required package: jsonlite
> Loading required package: stringr
> Loading required package: plyr
> Loading required package: dplyr
> 
> Attaching package: ‘dplyr’
> 
> The following objects are masked from ‘package:plyr’:
> 
>     arrange, count, desc, failwith, id, mutate, rename, summarise,
>     summarize
> 
> The following objects are masked from ‘package:stats’:
> 
>     filter, lag
> 
> The following objects are masked from ‘package:base’:
> 
>     intersect, setdiff, setequal, union
> 
> Error in `$<-.data.frame`(`*tmp*`, "name", value = c("googletest_prometheus-cpp",  :
>   replacement has 2 rows, data has 1
> Calls: $<- -> $<-.data.frame
> In addition: Warning message:
> In repos$name == name :
>   longer object length is not a multiple of shorter object length
> Execution halted
> ```
Opened https://codeberg.org/gm6k/git-unroll/pulls/2 to upstream the fix.
