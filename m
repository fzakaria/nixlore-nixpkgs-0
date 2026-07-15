From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jedi-language-server: 0.46.0 -> 0.47.0
Date: Wed, 15 Jul 2026 07:27:00 +0000
Message-ID: <542018.c4977973730@nixpkgs.nixlore.dev>
In-Reply-To: <542018@nixpkgs.nixlore.dev>
References: <542018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542018#issuecomment-4977973730
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR, and welcome to Nixpkgs! Just a few small comments that will make it easy for you next time:

- Please keep the PR template as is, and mark `[ ] -> [x]` as needed - no need to delete lines you might mark as `[x]` while working on the PR.
- Using `nixpkgs-review pr <pr-number> --post-result` after CI has finished evaluation should be more comfortable then writing the results by hand as part of the PR description.
- The commit description could simply reference upstream's GitHub diff or changelog. That's what https://github.com/Mic92/nix-update with the `--commit` flag does, and it is good enough for most version bumps that simply align themselves with upstream changes.
