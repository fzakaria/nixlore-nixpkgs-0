From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdns-scanner: 0.22.4 -> 0.23.1
Date: Mon, 15 Sep 2025 19:45:20 +0000
Message-ID: <436735.c3293680452@nixpkgs.nixlore.dev>
In-Reply-To: <436735@nixpkgs.nixlore.dev>
References: <436735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436735#issuecomment-3293680452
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
> git worktree add -d .worktree/backport-436735-to-release-25.05 origin/release-25.05
> cd .worktree/backport-436735-to-release-25.05
> git switch --create backport-436735-to-release-25.05
> git cherry-pick -x cee6f1174a05e2d09e578a83a9ad89aa2fec017a
> ```

I forgot that backporting does not work for mdns-scanner as it requires a newer rust version.
