From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telepresence: remove
Date: Fri, 29 Aug 2025 19:36:42 +0000
Message-ID: <435787.c3238042367@nixpkgs.nixlore.dev>
In-Reply-To: <435787@nixpkgs.nixlore.dev>
References: <435787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435787#issuecomment-3238042367
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> seems there are now merge conflicts.

Actually, it seems not.

However for some reason @wegank has labelled the PR with `status. merge conflict`. These days that should be the `labels.yml` workflow's responsiblity, not the @wegank bot, so I'm not sure why that happend.

Looks like the recent activity on the PR caused it to be [processed](https://github.com/NixOS/nixpkgs/actions/runs/17332574962/job/49211755772#step:6:42) by the GHA workflow (as I type this, no less).

I guess it is plausible that there were conflicts two weeks ago, when @wegank ran, and they've since been resolved on `master` with no changes to the PR. But it's still confusing that @wegank was labeling it at all, correctly or not.

cc @NixOS/nixpkgs-ci
