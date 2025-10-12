From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] duckdb: 1.3.2 -> 1.4.1; python3Packages.duckdb: 1.3.2 -> 1.4.1; python3Packages.{sqlglot,narwhals,frictionless}: fixes
Date: Sun, 12 Oct 2025 07:05:29 +0000
Message-ID: <444225.c3394005180@nixpkgs.nixlore.dev>
In-Reply-To: <444225@nixpkgs.nixlore.dev>
References: <444225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444225#issuecomment-3394005180
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Thanks for working on this! FYI 1.4.1 is out.
> > Also, could you revert #428654 as the fix should be present in this new release?
> 
> Thanks @GaetanLepage. It appears [duckdb/duckdb#19318](https://github.com/duckdb/duckdb/pull/19318) was merged after the release https://github.com/duckdb/duckdb/releases/tag/v1.4.1 so when I tried reenabling `test/issues/general/test_17757.test` in #445695 ( [cameronraysmith@08e320d](https://github.com/cameronraysmith/nixpkgs/commit/08e320d7e0c8a103f2c63bdab5fddae6e575d4b4) ) I got the same failure mentioned in [duckdb/duckdb#17757 (comment)](https://github.com/duckdb/duckdb/issues/17757#issuecomment-3032080432).

Ok, let's keep it for now then.
