From: "okwilkins" <okwilkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prime-agent: init at 0.7.0
Date: Sun, 09 Aug 2026 12:49:40 +0000
Message-ID: <550244.c5231604617@nixpkgs.nixlore.dev>
In-Reply-To: <550244@nixpkgs.nixlore.dev>
References: <550244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550244#issuecomment-5231604617
X-GitHub-Login: okwilkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this PR as it can no longer be reopened. GitHub marks a PR permanently closed when its head branch is force-pushed (the reopen button is disabled with "branch was forced-pushed or recreated").

What happened: the commit was re-squashed inside a shallow clone, which produced a commit disconnected from nixpkgs history (no common ancestor with master). Force-pushing it triggered the auto-close. The branch now contains a single clean commit (#a24bc047) based on current master.

I have made a a new PR it includes the `zeroMqCleanupPhase`, prefix fix and `nodejs` changes you suggested. Apologies for this.

The corrected version is in #550774.
