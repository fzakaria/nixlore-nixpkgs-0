From: "paschoal" <paschoal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyfa: update dependency
Date: Mon, 17 Nov 2025 17:30:16 +0000
Message-ID: <462542.c3543071037@nixpkgs.nixlore.dev>
In-Reply-To: <462542@nixpkgs.nixlore.dev>
References: <462542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462542#issuecomment-3543071037
X-GitHub-Login: paschoal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry, i'm a bit confused what problem you mean.

I tested this change you done (just wrapGAHook update) and it works as expected, so this PR itself is safe to merge.

on my comment to backporting - I had the impression that we could open a new PR with the version update only and backport (aka cherry-pick this commit in it) -- but reading the github action I understand now that backporting it is a new PR in itself, so hence my comment that rebasing it would be better.
