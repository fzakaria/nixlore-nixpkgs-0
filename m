From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: 0.194 -> 0.195
Date: Tue, 19 May 2026 20:22:36 +0000
Message-ID: <511320.r4322887987@nixpkgs.nixlore.dev>
In-Reply-To: <511320@nixpkgs.nixlore.dev>
References: <511320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511320#pullrequestreview-4322887987
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built pkgsMusl.elfutils and pkgsi686Linux.elfutils

FYI, I locally rebased your commit onto `git merge-base origin/master origin/staging` to test this so I could use master cache without all the unrelated staging mass rebuilds. I'd recommend that for future staging PRs, although feel free to correct me if there's a reason not to do that.

Reviewed-by: r-burns <r-burns@users.noreply.github.com>
