From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] use latest patch for bisect_ppx
Date: Thu, 18 Sep 2025 19:58:46 +0000
Message-ID: <444109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444109
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

The current patch applied to `bisect_ppx` was needed to make it work with the latest `ppxlib`, but the patch was actually incorrect. This issue is here: https://github.com/aantron/bisect_ppx/issues/450 ; it has been fixed in the PR where the original patch was taken from: https://github.com/aantron/bisect_ppx/pull/448

I am simply adding the new patch here.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/444109
base-commit: 2540a562466ef28546d62111f4657a5fc3af2a67
