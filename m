From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coredns: 1.14.2 -> 1.14.3
Date: Sat, 16 May 2026 11:55:40 +0000
Message-ID: <517990.r4303610436@nixpkgs.nixlore.dev>
In-Reply-To: <517990@nixpkgs.nixlore.dev>
References: <517990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517990#pullrequestreview-4303610436
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looking good, aarch64-darwin failure is not new.

Looking at the release notes of the 1.14.0 version I think bump 25.11 from 1.13.2 to 1.14.3 is reasonable. Can someone handle the backports?

https://coredns.io/2026/01/10/coredns-1.14.0-release/

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 517990 --additional-package coredns.tests`
Commit: `c8031835375819f9aee536875dbbb30b761d92aa`

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- coredns
- coredns.tests.coredns-external-plugins
- coredns.tests.kubernetes-multi-node
- coredns.tests.kubernetes-single-node
- kuma
- kuma-experimental

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
