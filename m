From: "nixpkgs-branch-check" <nixpkgs-branch-check@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinentry-{all,curses,emacs,gnome3,gtk2,qt,qt5,tty,mac}: migrate to by-name, use finalAttrs
Date: Sun, 21 Jun 2026 15:11:16 +0000
Message-ID: <533941.r4539886019@nixpkgs.nixlore.dev>
In-Reply-To: <533941@nixpkgs.nixlore.dev>
References: <533941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533941#pullrequestreview-4539886019
X-GitHub-Login: nixpkgs-branch-check
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging`, but 65 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto 47bfa50bc322c4c1caebb192ca9e91fcb8eeb733 aaa20b07b8480886659750f4fe547e5d9c179e44
  git push --force-with-lease
  ```
