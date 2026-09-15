From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] perlPackages: bulk security updates
Date: Tue, 15 Sep 2026 14:44:08 +0000
Message-ID: <563418.c5682261589@nixpkgs.nixlore.dev>
In-Reply-To: <563418@nixpkgs.nixlore.dev>
References: <563418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563418#issuecomment-5682261589
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-563418-to-release-26.05 origin/release-26.05
cd .worktree/backport-563418-to-release-26.05
git switch --create backport-563418-to-release-26.05
git cherry-pick -x 489a75f613fd13643b77e58217512120be1aff5e 9ffd40254c14f0a08bf49eb4ff07527dfa948684 c71af76b99b9063b6de90bbc33147ea9cb0afd38 e27c8da168cb998fce2b106098fc3c1170ad2f4e 8d26ff3a4025049a87bcb52fd7eba3e879e0cea0 c2c93af85319583946edd86b77dcae616c2a2bca da210312f7c8df3b1bd0ffe121fde2900abcf392 ab5e75490032e8eb4d943f69ae90fbf5f35d4c27 3629b02a8aa90b24c7b918d6188ccaafb7ba8b21
```
