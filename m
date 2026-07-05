From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy: 2.5.0 -> 2.5.1
Date: Sun, 05 Jul 2026 16:45:30 +0000
Message-ID: <538638.c4886785110@nixpkgs.nixlore.dev>
In-Reply-To: <538638@nixpkgs.nixlore.dev>
References: <538638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538638#issuecomment-4886785110
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For your information, the numpy 2.5.0 bump regressed at least numba, duckdb, fastparquet, pandas, astropy, xarray, dask and likely more.
> 
> I need you to come up with a strategy for testing for regressions to a reasonable degree, or these direct merges into staging will require some participation in the staging process.

There are many packages that directly depend on numpy, so I'm not sure how could I anticipate such failures in these specific packages. I guess I can note these packages specifically? I will try to be more involved next time when a central package like Numpy which I maintain is going through the `staging-next` process.
