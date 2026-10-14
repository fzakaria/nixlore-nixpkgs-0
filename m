From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.updater: write json files instead of editing nix
Date: Wed, 14 Oct 2026 21:31:40 +0000
Message-ID: <573007.r5524819895@nixpkgs.nixlore.dev>
In-Reply-To: <573007@nixpkgs.nixlore.dev>
References: <573007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573007#pullrequestreview-5524819895
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM! Confirmed the updater still works and IDEs build.

We'll have to see if CI still picks up maintainers, but from what you posted I'm also pretty sure it will.

We should probably in a follow-up PR then also get rid of `updater/updateInfo.json` and move that to the individual packages as well.

Reviewed-by: theCapypara <theCapypara@users.noreply.github.com>
