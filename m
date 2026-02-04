From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] archisteamfarm: rename, move to by-name
Date: Wed, 04 Feb 2026 10:02:37 +0000
Message-ID: <486744.r3750118101@nixpkgs.nixlore.dev>
In-Reply-To: <486744@nixpkgs.nixlore.dev>
References: <486744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486744#pullrequestreview-3750118101
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> Why are we backporting the rename? Adding an eval warning sounds like a slightly breaking change.

Agreed. I'm fine backporting the alias (which is still breaking for anyone using `allowAliasee = false`), but I'd rather avoid backporting warnings unless they're actually necessary on stable.

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
