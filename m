From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] jetbrains: pycharm/idea unified builds; deprecate writerside & aqua
Date: Mon, 15 Dec 2025 17:22:59 +0000
Message-ID: <471061.c3656788001@nixpkgs.nixlore.dev>
In-Reply-To: <471061@nixpkgs.nixlore.dev>
References: <471061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471061#issuecomment-3656788001
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just used the maintainer lists from 25.11 on the new entries for this PR.

I'd prefer to consider "syncing maintainers with master" to be a [separate logical unit](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions), so a separate commit. This way the _actual_ backport commit will be an exact cherry-pick.
