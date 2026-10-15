From: "mvillafuertem" <mvillafuertem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tmux: 3.7c -> 3.8; python3Packages.libtmux: 0.61.0 -> 0.62.0
Date: Thu, 15 Oct 2026 09:27:00 +0000
Message-ID: <573028.c6188882772@nixpkgs.nixlore.dev>
In-Reply-To: <573028@nixpkgs.nixlore.dev>
References: <573028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573028#issuecomment-6188882772
X-GitHub-Login: mvillafuertem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, 3.8 also fixes tmux/tmux#5326 (`choose-tree -f` ignores the filter on windows with more than one pane), which affects 3.7c users with filtered trees. I'm carrying the upstream fix (tmux/tmux@b05f0abeeb) as an overlay on 3.7c until this lands. Thanks for picking up the libtmux side too.
