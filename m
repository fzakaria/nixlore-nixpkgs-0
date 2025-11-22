From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.05] ci/github-script/bot: skip expired artifacts, log PR author; ci/github-script/reviewers: convert all usernames to lowercase
Date: Sat, 22 Nov 2025 20:12:07 +0000
Message-ID: <464086.c3567014662@nixpkgs.nixlore.dev>
In-Reply-To: <464086@nixpkgs.nixlore.dev>
References: <464086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464086#issuecomment-3567014662
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, this is a funny one. I force-pushed to my branch after it was added to the merge queue (so that latest change wasn't merged), but the backport workflow is only looking at the latest (unmerged) change on the branch...
