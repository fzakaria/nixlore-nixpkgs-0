From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/bot: label PRs for unmaintained packages
Date: Wed, 23 Sep 2026 21:24:22 +0000
Message-ID: <565394.c5803177112@nixpkgs.nixlore.dev>
In-Reply-To: <565394@nixpkgs.nixlore.dev>
References: <565394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565394#issuecomment-5803177112
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `9.needs: reviewer` will disappear as soon as a review is requested, which is not a condition that interests me personally when looking for PRs to review.

Indeed, that's the main subtle difference I see; once someone has reviewed a PR it no longer "needs" a reviewer. In theory. However, whether it has "no maintainers" will not change (unless changes are pushed that affect additional packages).

> `9.needs: reviewer` is added in cases like [this one](https://github.com/NixOS/nixpkgs/pull/566263), for reasons I don't actually understand.

I suspect that is because the maintainer is not a member of the NixOS org, and therefore cannot be requested for review. Im on my phone now, so can't easily dig through the `bot.yml` workflow run logs to check, but that's usually why that happens.
