From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] render-cli: init at 2.5.0
Date: Mon, 03 Nov 2025 10:41:25 +0000
Message-ID: <457928.c3479888347@nixpkgs.nixlore.dev>
In-Reply-To: <457928@nixpkgs.nixlore.dev>
References: <457928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457928#issuecomment-3479888347
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OP, note that we have local title conventions (apply for both commits and PRs). The correct format should be `PROGRAM: CHANGES`, if you're editing a package, or `nixos/PROGRAM: CHANGES`, if it's a NixOS module.

Plus keep it under two commits: the maintainer one and the package one. All fixes must be squashed to the respective commits.

See more in the contributing docs.

May `git commit --amend`, `git rebase -i` and `git push --force-with-lease` be with you 🖖
