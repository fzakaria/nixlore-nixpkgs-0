From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.asterix_decoder: init at 0.7.9
Date: Wed, 22 Oct 2025 19:01:34 +0000
Message-ID: <454494.c3433818074@nixpkgs.nixlore.dev>
In-Reply-To: <454494@nixpkgs.nixlore.dev>
References: <454494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454494#issuecomment-3433818074
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OP, note that we have local title conventions (apply for both commits and PRs). The correct format should be `PROGRAM: CHANGES`, if you're editing a package, or `nixos/PROGRAM: CHANGES`, if it's a NixOS module. You got the commits right, just rename the PR to match the package init commit.

Also on hygiene: minor edits (like your third commit) aren't worth their own commits, amend/fixup them to respective ones.

See more in the contributing docs.

May `git commit --amend`, `git rebase -i` and `git push --force-with-lease` be with you 🖖
