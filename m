From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [tracking] build-support: coqPackages modernization
Date: Mon, 25 Aug 2025 13:18:39 +0000
Message-ID: <436776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436776
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When updating coq-record-update in https://github.com/NixOS/nixpkgs/pull/436770, I found out that the use of `release.<version>.hash` mentioned in [documentation](https://github.com/NixOS/nixpkgs/blob/3ce8806f8aa5999cf6924a5de90359db17c43e58/doc/languages-frameworks/coq.section.md?plain=1#L111) (introduced in #342399) is not implemented in `mkCoqDerivation` build-support.

This is meant to be a tracking issue to implement `release.<version>.hash` in coq build support, migrate existing coq packages using `release.<version>.sha256` to `release.<version>.hash`, and conforming to current nixpkgs best practices as mentioned in #294372.

A quick search returned around 90 results: https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+mkCoqDerivation+release.+.sha256&type=code

cc @NixOS/coq

---
GitHub: https://github.com/NixOS/nixpkgs/issues/436776
