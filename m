From: "VTimofeenko" <VTimofeenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.snowflake-connector-python: 4.3.0 -> 4.8.1
Date: Wed, 04 Nov 2026 23:58:34 +0000
Message-ID: <545397.c6645610355@nixpkgs.nixlore.dev>
In-Reply-To: <545397@nixpkgs.nixlore.dev>
References: <545397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545397#issuecomment-6645610355
X-GitHub-Login: VTimofeenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>This seems off. How did you test this?

I have a branch stacked on top of this one where I built and manually tested `snowflake-cli`. I was hoping this PR would be quick to merge.

More info in the [original issue](https://github.com/NixOS/nixpkgs/issues/543941#issuecomment-5074638053). [Branch in question](https://github.com/VTimofeenko/nixpkgs/tree/bump-snowflake-cli). There has been a number of updates to snowcli since though.

> Your commit message should have the prefix python3Packages.snowflake-connector-python: ... instead of snowflake-connector-python. The latter attribute doesn't exist.

Fixed.

> Please make sure you follow our [policy on AI/automation](https://github.com/NixOS/nixpkgs/blob/cb05a63e8584e596c5747f368669e7c7ff3615aa/CONTRIBUTING.md#automationai-policy).

Assuming it's about the missing `Assisted-by` trailer, I fixed that.

With regards to AIO tests: as a non-maintainer of this package, I am not sure how surgical a bump can really be. In principle, I am for disabling those tests due to preview nature of the feature.

I have force-pushed an updated commit, but I have not rebased it or re-ran `nixpkgs-review`
