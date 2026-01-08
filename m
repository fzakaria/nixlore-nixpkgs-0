From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] x{clock,fd,fs}: refactor & move to pkgs/by-name from xorg namespace
Date: Thu, 08 Jan 2026 16:14:34 +0000
Message-ID: <470447.r3640172052@nixpkgs.nixlore.dev>
In-Reply-To: <470447@nixpkgs.nixlore.dev>
References: <470447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470447#pullrequestreview-3640172052
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging`, but 112 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto 719f19e8e447a52152aee8061c7a2951f9254f14 2b271e9cf041e7f3d55a2284dec7a71fbff09bc1
  git push --force-with-lease
  ```
