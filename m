From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Reapply "stdenv: Add CPE fields to meta"
Date: Mon, 01 Sep 2025 06:01:24 +0000
Message-ID: <439074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439074
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit de74f9caf0854a9ee8c39774cf4521870fa1f44a from https://github.com/NixOS/nixpkgs/pull/438527 that reverted https://github.com/NixOS/nixpkgs/pull/409797.
Added a change that removes all `null` values from `meta.identifiers` to satisfy `nix-env`'s XML and JSON outputs.
Unfortunately, this means that our API will have "holes" for fields with unknown values.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/439074
base-commit: f892cc7cb958d1dcc2741f6576fa8810434921ee
