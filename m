From: "mettke" <mettke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Backport_to_Stable:_codex_0.133.0_=E2=86=92_0.146.0?=
Date: Thu, 13 Aug 2026 08:49:02 +0000
Message-ID: <552214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552214
X-GitHub-Login: mettke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Package name

codex

### Version in unstable

0.146.0

### Version in stable

0.133.0

### Reasoning for backport

The current stable NixOS 26.05 package ships Codex `0.133.0`, which appears to be incompatible with the current OpenAI Codex backend during remote context compaction.

The failure is reproducible with:

```text
Error running remote compact task: unexpected status 404 Not Found:
{"detail":"Not Found"},
url: https://chatgpt.com/backend-api/codex/responses/compact
```

Since this breaks normal Codex operation on the stable branch rather than merely missing newer features, backporting the newer Codex release would restore compatibility with the currently deployed backend.


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this backport does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+in%3Atitle+backport).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+port+to+stable%22+).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/552214
