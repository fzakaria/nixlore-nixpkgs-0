From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [Backport release-25.05] ci/github-script/prepare: move more steps from workflow
Date: Wed, 20 Aug 2025 17:28:22 +0000
Message-ID: <435325.c3207402663@nixpkgs.nixlore.dev>
In-Reply-To: <435325@nixpkgs.nixlore.dev>
References: <435325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435325#issuecomment-3207402663
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ``[err] line 489: User "@donteatoreo" is not a member of the organization "NixOS" or has no access to repository "nixpkgs"``

Looks like https://github.com/NixOS/nixpkgs/pull/435327 (31e7a5516eb031e476eeb6e721675016592e7070) needs (partially?) backporting to get this backport green.
