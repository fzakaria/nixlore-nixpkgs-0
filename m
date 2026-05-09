From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [25.11] fluxcd: 2.7.5 -> 2.8.6
Date: Sat, 09 May 2026 09:59:49 +0000
Message-ID: <515651.c4412230634@nixpkgs.nixlore.dev>
In-Reply-To: <515651@nixpkgs.nixlore.dev>
References: <515651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515651#issuecomment-4412230634
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While changes LGTM, the commits aren't quite right yet.

To backport commits, it is advised to use `git cherry-pick -x <commit-ids...>` as described here: https://github.com/NixOS/nixpkgs/blob/3c814b9d108c516ffedda4403587523bb491d487/CONTRIBUTING.md#manually-backporting-changes

While this obviously generates more commits, it does make it easier to match changes to their counterparts in master. Obviously some cherry-picked commits won't apply cleanly due to divergence of unstable to stable. Those conflicts will then have to be resolved locally, which the `PR / Check / cherry-pick` workflow will flag. Those can then be dismissed by a committer, so you don't have to worry about it, unless there is some unexpected difference.
