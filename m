From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] netboxPlugins: migrate to finalAttrs
Date: Mon, 22 Jun 2026 11:27:37 +0000
Message-ID: <529981.c4767769914@nixpkgs.nixlore.dev>
In-Reply-To: <529981@nixpkgs.nixlore.dev>
References: <529981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529981#issuecomment-4767769914
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-529981-to-release-26.05 origin/release-26.05
cd .worktree/backport-529981-to-release-26.05
git switch --create backport-529981-to-release-26.05
git cherry-pick -x 6f6f8887b2080262e7f9846d7abbc4cb1d04042c c718bd2beaef42e7d6635a080e9b6d88aea53a70 e4afd940a7fd3527950999f9a62321cbe74f91a9 27fe6eb5b0881521dc28e5ef8ab751fcec342b06 777782121057234f3c65071cc49a4678765c49f1 24e7cb05e0dbbe1dc9ba2125a4ce179773e06c65 5f83b30e5832371842b973d8dceac9cb8921d15e 21e6d9eb78e693da3d0ddf597c380f778fd84496 de4f1141234330477453e96b06270e492a3856ce 8a3e15001395a7d374e060b371bffb5313b891ae befb7b839b635bda879bdcf8d5f88fbda4a64daf c15120862e0e15633d66137f674d69402d395721 ea3fe54ecd27773bf559c5410eb7fec7961a32cc 788919a370664295e44cbfe8fae95e31f6668a97 be5633c2cbfaa1f83dea35aea4bf63dda8cd0abf 93a7a72dbe3cb143ff00a1bab85eea1ebc9e7083
```
