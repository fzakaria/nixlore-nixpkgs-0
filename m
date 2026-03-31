From: "florianow" <florianow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_opencode_1.3.2_=E2=86=92_1.3.9?=
Date: Tue, 31 Mar 2026 08:53:30 +0000
Message-ID: <505235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505235
X-GitHub-Login: florianow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Package name

opencode

### Upstream version

1.3.9

### Nixpkgs version

1.3.2

### Changelog

https://github.com/anomalyco/opencode/releases/tag/v1.3.9

### Additional context

Version 1.3.2 has a bug where GitHub Copilot OAuth tokens don't persist across sessions, requiring users to re-authenticate with `/connect` every time they open a new terminal/tmux session.

This was fixed in later versions. Related upstream issues:
- https://github.com/anomalyco/opencode/issues/18935 (GitHub Copilot Enterprise 400 Bad Request - closed/fixed)
- https://github.com/anomalyco/opencode/pull/18782 (fix: add token exchange and editor headers)

The package uses `buildBunPackage`, so updating requires bumping both the source hash and `npmDepsHash`.

### Notify maintainers

@pyrox0

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an open pull request or in Nixpkgs Unstable.
- [x] I assert that this is not a duplicate of any known issue.
- [x] I assert that I have read the NixOS Code of Conduct and agree to abide by it.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505235
