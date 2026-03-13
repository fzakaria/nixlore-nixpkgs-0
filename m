From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: workflows/bot: tries indefinitely to merge draft PRs
Date: Fri, 13 Mar 2026 21:07:34 +0000
Message-ID: <499676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499676
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

If a PR is marked as a draft but is otherwise eligible for merge-bot merge, and merge-bot merge is triggered, the bot will post "Merge failed with: Error: Pull request Pull request is a draft" every 20 minutes. As a maintainer, it's not obvious how to stop it doing that: I don't have permission to unmark the PR as a draft, and the author (r-ryantm) is a bot and therefore isn't going to do that either.

### Steps to reproduce

1. Find a draft PR that's eligible for merge-bot merge
2. Make the merge bot try to merge it
3. Wait

### Expected behaviour

"PR is not a draft" should be included in the merge-readiness checklist, probably.

### Additional context

Example PR: #474269

### Notify maintainers

@NixOS/nixpkgs-ci 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/499676
