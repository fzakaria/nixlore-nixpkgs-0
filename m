From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.taskw-ng: fix build
Date: Mon, 23 Mar 2026 08:39:14 +0000
Message-ID: <501431.r3990128460@nixpkgs.nixlore.dev>
In-Reply-To: <501431@nixpkgs.nixlore.dev>
References: <501431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501431#pullrequestreview-3990128460
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that all of `python3{12,13,14}Packages.taskw-ng` build on `x86_64-linux`
- See the nixpkgs-review result for build results on other platforms
- Verified that `python314Packages.taskw-ng` is importable without error in a nix-shell with taskwarrior2

Thank you!

Reviewed-by: thunze <thunze@users.noreply.github.com>
