From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] workflows/lint: fully skip the `commits` job in Merge Queues
Date: Thu, 18 Dec 2025 13:14:13 +0000
Message-ID: <472018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472018
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up to https://github.com/NixOS/nixpkgs/pull/470523

While the JS script already returned early, we can save a few resources by skipping the job entirely when there's no `pull_request` context.

## Testing

If the `Test` workflow runs the `Lint / commits` job against this PR, then everything is working correctly.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/472018
base-commit: 6dc87b326cef973e51ed3d2ffbdbe6240917a7be
