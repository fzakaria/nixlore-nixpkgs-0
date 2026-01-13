From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python314Packages.ibis-framework: disable additional failing test
Date: Tue, 13 Jan 2026 23:12:24 +0000
Message-ID: <477891.c3746971270@nixpkgs.nixlore.dev>
In-Reply-To: <477891@nixpkgs.nixlore.dev>
References: <477891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477891#issuecomment-3746971270
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failures: 
* `compressai` and `wandb` are due to an issue in `torch` https://github.com/pytorch/pytorch/issues/172254 
* `coiled` is due to `gilknocker`, fix in #479854
* `nibabel` #479866 
* `datalad` #479872
* `skytemple-*` blocked by a broken `armips` build, no clear way to update to fix. It may take pinning the compiler. @marius851000

The rest of the build issues are dependents and resolved by the PRs above.
