From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-25.11] shellhub-agent: 0.21.5 -> 0.24.2
Date: Sat, 16 May 2026 07:47:49 +0000
Message-ID: <520691.r4303343729@nixpkgs.nixlore.dev>
In-Reply-To: <520691@nixpkgs.nixlore.dev>
References: <520691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520691#pullrequestreview-4303343729
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to backport that version bump you must backport all intermediate version bumps with `cherry-pick -x` and not create a new accumulated commit.

To me, it looks like we'd want to go with https://github.com/shellhub-io/shellhub/releases/tag/v0.21.7 instead here, because they seem to be patching the 0.21.x tree.
