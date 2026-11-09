From: "VTimofeenko" <VTimofeenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.snowflake-connector-python: 4.3.0 -> 4.8.1
Date: Mon, 09 Nov 2026 21:58:41 +0000
Message-ID: <545397.c6752563034@nixpkgs.nixlore.dev>
In-Reply-To: <545397@nixpkgs.nixlore.dev>
References: <545397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545397#issuecomment-6752563034
X-GitHub-Login: VTimofeenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can you also add the fix for snowflake-cli (adding click to the dependencies)? It'll be easier than messing with two PRs where one depends on the other.

Sure can, there is a [branch](https://github.com/VTimofeenko/nixpkgs/tree/bump-snowflake-cli-3-33-0) that builds 3.33.0 successfully. Manual tests are OK too.

That being said, I am not sure if this PR needs to be expanded. It's taken a while as is, I am afraid that adding snowcli will extend the timeline
