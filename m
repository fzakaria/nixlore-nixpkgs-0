From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdns-scanner: 0.17.1 -> 0.21.0
Date: Thu, 31 Jul 2025 15:05:03 +0000
Message-ID: <429177.c3140330177@nixpkgs.nixlore.dev>
In-Reply-To: <429177@nixpkgs.nixlore.dev>
References: <429177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429177#issuecomment-3140330177
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).
> 
> Please cherry-pick the changes locally and resolve any conflicts.
> 
> ```shell
> git fetch origin release-25.05
> git worktree add -d .worktree/backport-429177-to-release-25.05 origin/release-25.05
> cd .worktree/backport-429177-to-release-25.05
> git switch --create backport-429177-to-release-25.05
> git cherry-pick -x b051aaa914986dfe38e8a45b887dc41bf22dc0d5
> ```

Now I remember, that's because #422647 was merged into staging.
