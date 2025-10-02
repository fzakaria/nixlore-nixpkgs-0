From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containerlab: 0.69.3 -> 0.70.2
Date: Thu, 02 Oct 2025 17:54:10 +0000
Message-ID: <448035.c3362361217@nixpkgs.nixlore.dev>
In-Reply-To: <448035@nixpkgs.nixlore.dev>
References: <448035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448035#issuecomment-3362361217
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Note that we have local title conventions (apply for both commits and PRs). The correct format should be `PROGRAM: CHANGES`, if you're editing a package, or `nixos/PROGRAM: CHANGES`, if it's a NixOS module.
2. Package update should only take one commit. Squash your efforts into one.
3. (not Nixpkgs specific, but something that I consider a universal thing) Do not merge inside the contributing branch, it must remain linear. If you really need a fresher `master`, update `master` and rebase your branch onto it.

See more in the contributing docs.

May `git commit --amend`, `git rebase -i` and `git push --force-with-lease` be with you 🖖
