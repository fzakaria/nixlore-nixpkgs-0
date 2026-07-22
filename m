From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] luarocks-packages.csv: fix unsupported comment + bumped luarocks-nix
Date: Wed, 22 Jul 2026 11:58:44 +0000
Message-ID: <505122.c5045495217@nixpkgs.nixlore.dev>
In-Reply-To: <505122@nixpkgs.nixlore.dev>
References: <505122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505122#issuecomment-5045495217
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Due to treefmt's inability to check only the diff, the trailing white spaces from this PR is causing CI checks of other PRs to fail, including
> 
>     * PR [lib.makeScopeWithSplicing':  fix `overideScope` and splice output with spliced `newScope` #544225](https://github.com/NixOS/nixpkgs/pull/544225)
> 
>     * PR [lib.setFunctionArgs: preserve existing callable set attributes #544370](https://github.com/NixOS/nixpkgs/pull/544370)

I doubt it's because of this PR. There's an `.editorconfig` file in the directory telling `editorconfig-checker` to ignore trailing whitespaces.

You have an accidentally committed ghost file in one of your PRs (https://github.com/NixOS/nixpkgs/pull/544370#discussion_r3629989202). That's probably the culprit.
