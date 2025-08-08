From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.torch: 2.7.1 -> 2.8.0
Date: Fri, 08 Aug 2025 09:51:23 +0000
Message-ID: <431973.c3167275202@nixpkgs.nixlore.dev>
In-Reply-To: <431973@nixpkgs.nixlore.dev>
References: <431973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431973#issuecomment-3167275202
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zeuner `unroll-src` fails with:
```
nixpkgs on  update/python3Packages.torch took 3s
❮ ./result 2.8.0 > pkgs/development/python-modules/torch/source/src.nix
Loading required package: processx
Loading required package: jsonlite
Loading required package: stringr
Loading required package: plyr
Loading required package: dplyr

Attaching package: ‘dplyr’

The following objects are masked from ‘package:plyr’:

    arrange, count, desc, failwith, id, mutate, rename, summarise,
    summarize

The following objects are masked from ‘package:stats’:

    filter, lag

The following objects are masked from ‘package:base’:

    intersect, setdiff, setequal, union

Error in `run("bash", c("-c", paste(c(paste0("cd ", fetched), paste0("git checkout ", …`:
! System command 'bash' failed
---
Exit status: 128
Stderr:
fatal: unable to read tree (3ed8d2ec4ba35ef5d9d8353826209b6f868f63d3)
---
Backtrace:
1. global clone_missing()
2. processx::run("bash", c("-c", paste(c(paste0("cd ", fetched), paste0("git checkout "…
3. processx:::throw(new_process_error(res, call = sys.call(), echo = echo, …
Execution halted
```

Any idea?
