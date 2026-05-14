From: "stealthybox" <stealthybox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [25.11] fluxcd: 2.7.5 -> 2.8.6
Date: Thu, 14 May 2026 04:21:37 +0000
Message-ID: <515651.c4447480358@nixpkgs.nixlore.dev>
In-Reply-To: <515651@nixpkgs.nixlore.dev>
References: <515651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515651#issuecomment-4447480358
X-GitHub-Login: stealthybox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, the logical changes and aggregate commits are in matching order with master, and the changes match and are attributed to commits that actually cause the net change.
People were not backporting every commit, so stacking them together creates no-op changes.
This commit history looks quite clear and easy to follow to me.
I have already put in the manual work of reconciling the diffs with the changes that need to be carried on the release branch.
Is this not sufficient?
