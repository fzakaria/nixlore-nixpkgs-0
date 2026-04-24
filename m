From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prometheus-bind-exporter: 0.7.0 -> 0.8.0, bind: add json_c support
Date: Fri, 24 Apr 2026 16:34:24 +0000
Message-ID: <489588.r4172036886@nixpkgs.nixlore.dev>
In-Reply-To: <489588@nixpkgs.nixlore.dev>
References: <489588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489588#pullrequestreview-4172036886
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to `staging-nixos`, but 86 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging-nixos` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-nixos HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto e9276bcd8264908b0c612b57906c7ea21fe1a0e6 9fbfe38ef3db396b357c3438c016d0dbc8cb7129
  git push --force-with-lease
  ```
