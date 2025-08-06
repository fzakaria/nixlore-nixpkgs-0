From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] workflows/eval: disable swap
Date: Wed, 06 Aug 2025 18:35:30 +0000
Message-ID: <431491.c3161186979@nixpkgs.nixlore.dev>
In-Reply-To: <431491@nixpkgs.nixlore.dev>
References: <431491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431491#issuecomment-3161186979
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the `Eval / compare (pull_request)` failure happens, because this tries to compare a different number of chunks between this branch and `release-25.05`.

Does this imply that we could have issues for PRs that are based on a commit which ran with the old chunksize, but then the PR itself (re)-runs CI with the new chunksize?

> I have no idea why this didn't fail in the original PR, though.

This inconsistency is definitely confusing!
