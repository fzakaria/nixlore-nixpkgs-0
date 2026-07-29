From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetry: fix tests broken due to virtualenv update
Date: Wed, 29 Jul 2026 11:18:22 +0000
Message-ID: <546940.c5117018525@nixpkgs.nixlore.dev>
In-Reply-To: <546940@nixpkgs.nixlore.dev>
References: <546940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546940#issuecomment-5117018525
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jbaum98 (tomlkit maintainer)
@zevisert (poetry-plugin-migrate maintainer)
@mweinelt (Last tomlkit update).
Updating tomlkit to the latest version fixes the build poetry-plugin-migrate (by fixing its test phase).
Do you think that disabling the test `test_non_interactive` in poetry-plugin-migrate for now is reasonable to fix its build (quick and dirty).
And then we wait for the tomlkit update, which causes a mass rebuild and will take time through the staging cycles.

Meanwhile, I remove the tomlkit update from this PR to avoid the mas rebuild.
