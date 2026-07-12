From: "flaviut" <flaviut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdalMinimal: skip test_zarr_read_simple_sharding
Date: Sun, 12 Jul 2026 23:31:14 +0000
Message-ID: <540826.c4953212219@nixpkgs.nixlore.dev>
In-Reply-To: <540826@nixpkgs.nixlore.dev>
References: <540826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540826#issuecomment-4953212219
X-GitHub-Login: flaviut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what's going on with your build failures @dotlambda but if you look at the code this PR is incapable of causing those packages to regress. It's a strictly more permissive build.
