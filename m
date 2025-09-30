From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 2.4.8 -> 2.4.9
Date: Tue, 30 Sep 2025 07:57:19 +0000
Message-ID: <446014.c3350495775@nixpkgs.nixlore.dev>
In-Reply-To: <446014@nixpkgs.nixlore.dev>
References: <446014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446014#issuecomment-3350495775
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Revert PR:

- #447409

@iljod For future reference: my guess is that you only tested the old version of your PR due to the Git reference being locked to an older commit in `flake.lock` or some similar misunderstanding. Consider doing tests by building directly from a `nixpkgs` checkout where there are fewer moving parts.

It should never be necessary to close and open multiple PRs for the same thing due to “messed up” Git history: you can always generate a correct history locally and force-push it over your existing branch to correct the PR in place.

@SuperSandro2000 That `nixpkgs-review` bot is not helpful for unfree packages. If nothing else, perhaps it could be fixed to print a warning if it didn’t find any free packages to rebuild?
