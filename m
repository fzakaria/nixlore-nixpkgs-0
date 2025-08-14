From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove nixfmt from update scripts' shebangs
Date: Thu, 14 Aug 2025 10:01:24 +0000
Message-ID: <433588.r3119949775@nixpkgs.nixlore.dev>
In-Reply-To: <433588@nixpkgs.nixlore.dev>
References: <433588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433588#pullrequestreview-3119949775
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'd still like to investigate having the update scripts load the nixpkgs shell themselves and/or detect whether they are in one, so that that can display a helpful error message. Expecting maintainers to _just know_ they should already be in the shell is not ideal.

But for now, expecting maintainers to enter the shell themselves (or use direnv) is acceptable, and this PR brings consistency to the remaining update scripts.

LGTM

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
