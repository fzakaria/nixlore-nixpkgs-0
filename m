From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] .github/PULL_REQUEST_TEMPLATE: shorten
Date: Thu, 17 Jul 2025 14:42:06 +0000
Message-ID: <425831.rc2213549758@nixpkgs.nixlore.dev>
In-Reply-To: <425831.rc2213294001@nixpkgs.nixlore.dev>
References: <425831@nixpkgs.nixlore.dev> <425831.rc2213294001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425831#discussion_r2213549758
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/created.yml b/.github/workflows/created.yml

I'm not convinced.

If the target audience of the footer is users who are likely to leave a "me too" or "+1" comment, then I think this applies equally to issues _and_ PRs.

I find it unlikely that users who are unaware of the "reaction" feature, or unaware that it is the preferred way to convey importance, would be confident reviewing a PR.

Further, they would probably not be aware that it is also acceptable to approve a PR with caveats; e.g. "This SGMT but I haven't tested it and don't fully understand the changes".

If the goal was to encourage more reviews than reactions, then I believe that'd _still_ need a footer. And wonder whether we even _want_ to encourage such low-value reviews, over reactions.
