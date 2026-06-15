From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] COSMIC stable 1.0.16
Date: Mon, 15 Jun 2026 12:59:25 +0000
Message-ID: <530443.c4708164295@nixpkgs.nixlore.dev>
In-Reply-To: <530443@nixpkgs.nixlore.dev>
References: <530443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530443#issuecomment-4708164295
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-26.05
git worktree add -d .worktree/backport-530443-to-release-26.05 origin/release-26.05
cd .worktree/backport-530443-to-release-26.05
git switch --create backport-530443-to-release-26.05
git cherry-pick -x de97844be34bd2dfbef03539dea1e675a8de4269 4fd38cc40f278c034df40bfa365d74e3aba15fb5 64262168b544a897026588406a8624288e112f33 fa83f1996db053dd7b9306443432a04203c41c44 9fc8e2bc00304f70dd10e3be9ea7fe0da366d416 d74923a7319a417adb26016fc2273d85f271c3b5 0222a82ac2ea36cdf97984bc32617ebc162c34e1 72f2c6d0abe723bad29388c92406ccde9850fc6a d484d8e9cc9e270a1ea8fbb2e676be45a556a51c 270e90a4df411b4a440306e0adbbdbe5f336b46a cc68250df0b917b8a55b9c33ca94a4eb8644cc1b 68f7fff13d05aea2fc698056505c694b5ac7d508 0a021218702d019c43d15d02ca76bc2a1decbd31 1420532dfa5042235227552ec3e6cee53b86c30c 743076232cf59ebd8156b8cdb757b658f9ec65c2 968794b9e1e7815501c17d6f9976d5002e8c9be9 266e078613dada471c257f1dc1d942b3c941a0b5 760bdf2a67cf3c465cbf33e96d864c263e612555 bca380403b7dc301780ba4b898c6811e9c770989 30e3096e6f69bd056b7fbcaa472530d04de4252a 3335360cb18b7729725038704f7bfe8a14c7fba4 914154f66d60400b7860e7c293c05482c97f33bd 989b10591b0a4014212540a12e91e9350338df2b 19dd18994fb6ca7723f14f77963e70da5a53cb2d c0fd72cc5d019b7d18d78a27d046b95ee10fbd9a 92f1bf4ee02e2030645e156313b0b57c1e66ae45 cbe1f8981a86a1f978946d6ae74a27109842d974
```
