From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.snowflake-connector-python: 4.3.0 -> 4.8.1
Date: Wed, 04 Nov 2026 14:56:06 +0000
Message-ID: <545397.r5770207745@nixpkgs.nixlore.dev>
In-Reply-To: <545397@nixpkgs.nixlore.dev>
References: <545397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545397#pullrequestreview-5770207745
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happy to move this forward. Though I have one question and a few suggestion to avoid future breakage.

> all findings independently verified by `nixpkgs-review` and manual tests of `snowcli` functionality

> ❌ 2 packages failed to build:
>     * snowflake-cli

This seems off. How did you test this?

Moreover:

- Your commit message should have the prefix `python3Packages.snowflake-connector-python: ...` instead of `snowflake-connector-python`. The latter attribute doesn't exist.
- Please make sure you follow our [policy on AI/automation](https://github.com/NixOS/nixpkgs/blob/cb05a63e8584e596c5747f368669e7c7ff3615aa/CONTRIBUTING.md#automationai-policy).
