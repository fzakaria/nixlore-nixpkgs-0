From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] COSMIC stable 1.0.1
Date: Thu, 01 Jan 2026 20:33:22 +0000
Message-ID: <475565.c3704083986@nixpkgs.nixlore.dev>
In-Reply-To: <475565@nixpkgs.nixlore.dev>
References: <475565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475565#issuecomment-3704083986
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.11
git worktree add -d .worktree/backport-475565-to-release-25.11 origin/release-25.11
cd .worktree/backport-475565-to-release-25.11
git switch --create backport-475565-to-release-25.11
git cherry-pick -x 16f5c37a28c7d8f00474719a88eec02aa54ab3ce 8b0fbea344103faaa1b983d09624118c7aa4438f d61af7778d291a3ff0cc32cd5fff863d2522cab5 0129ed0e3fa3dc4502e8f7d496d4440e2a34895a aca6befa68ceb3c0b751531588497084c7dddf6e 707e5063f2508adf1abd6319cace38862b6ecd6f e2d6d2649a1c336e21ecf827705bb80de0ef995b dd4f13294d9a80ff306ef6c5f511a71fdb5f34ca a1fa366bfb6fd8124f8dca3fd93aa42fab98dd9b 8856fec6f61e4377656c5269740f232f8f283a2c 907ab86c9ae2a59bba7142395fa7242bd46ea7f6 95a6eebc7204847cbc8a35a6662f3f68cea4af31 9cdad205ce7ffe1be979f28463d0ee873bdc5ab8 c6a244be4089862c02ef3d8845fae8d2fafa6ba3 4e39b877666e3fb65a6442417ef8fb33fe320d49 f50b7ddad72beaafccbe1aa91bc8a79b71542d25 f68d1ac0dedb65cf41a9b864886485102f64e228 f7a7eee084b814a1ec284fd06c327ec1ed2ad6f6 84b30e4283d77e4979d6cb89a1c18941e7eebc54 669a75024b6d0b25ff80f376eabf73c7b608cd6f 219e1e2c19e517a0d43677345d955ee31a6accf3 d494f40b5ce5e108994f790e1073c31506de0015 6e4e85e6c42e3c8895d05a55a5795d820f745a6f 82888a876e281f1c2757e96ae8a77364f42e8fb0 24c41454f78c613122e7e8e233cdd68e723cba7a 8b104c7a961a6f021941b0c333962f73e48a2a3c
```
