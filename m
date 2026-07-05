From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy: 2.5.0 -> 2.5.1
Date: Sun, 05 Jul 2026 11:05:56 +0000
Message-ID: <538638.c4885771895@nixpkgs.nixlore.dev>
In-Reply-To: <538638@nixpkgs.nixlore.dev>
References: <538638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538638#issuecomment-4885771895
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For your information, the numpy 2.5.0 bump regressed at least numba, duckdb, fastparquet, pandas, astropy, xarray, dask and likely more.

I need you to come up with a strategy for testing for regressions to a reasonable degree, or these direct merges into staging will require some participation in the staging process.
