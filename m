From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.TestLWPUserAgent: skip network tests
Date: Sun, 22 Nov 2026 02:36:48 +0000
Message-ID: <591139.c7073014219@nixpkgs.nixlore.dev>
In-Reply-To: <591139@nixpkgs.nixlore.dev>
References: <591139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591139#issuecomment-7073014219
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked the PR and its impact on dependent packages on Linux. All builds are successful.

nixpkgs-review result:

* Tested on `x86_64-linux` with `nixpkgs-review pr 591139` against the current `master`.
* All 7 packages built successfully, including `hydra`, `rt`, `Catmandu`, `NetAmazonS3` and `SeleniumRemoteDriver`.
* No build failures.

The dependent packages continue to build successfully as well. The PR only changes the behavior for tests that need network access during the build and are therefore skipped in the sandbox.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 591139`
Commit: `2c3b4bf87dd9e373870a67841eaaef8e9d16c456`

---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- hydra
- perl5Packages.CSSInliner
- perl5Packages.Catmandu
- perl5Packages.NetAmazonS3
- perl5Packages.SeleniumRemoteDriver
- perl5Packages.TestLWPUserAgent
- rt

---

Note: This comment was created with the help of a translation tool.
