From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ci/github-script: prep for typescript, convert check-target-branch
Date: Mon, 10 Aug 2026 23:49:09 +0000
Message-ID: <550500.r4901398720@nixpkgs.nixlore.dev>
In-Reply-To: <550500@nixpkgs.nixlore.dev>
References: <550500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550500#pullrequestreview-4901398720
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> > I typically also add a "check typescript in CI" step to a linting workflow, too, but that could be a separate PR.
> 
> It'll have to be if we want the test workflow to pass, as we'll want to use the package-lock.json from the trusted checkout.

SGTM. Some review comments below relate to the now-dropped changes; posting them anyway for posterity.

We can avoid the spaces->tabs reformat by updating editorconfig, so blocking on that. But otherwise LGTM.
