From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] open62541: 1.4.13 -> 1.4.14
Date: Tue, 21 Oct 2025 06:37:28 +0000
Message-ID: <454098.r3358931241@nixpkgs.nixlore.dev>
In-Reply-To: <454098@nixpkgs.nixlore.dev>
References: <454098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454098#pullrequestreview-3358931241
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Requesting backport because the release contains fixes for [memory leaks and use-after-free](https://github.com/open62541/open62541/releases/tag/v1.4.14).

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 454098`
Commit: `5e81944a42e9d4b8da332c58fe6871cd1698c5b8`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- open62541
- open62541pp

Reviewed-by: panicgh <panicgh@users.noreply.github.com>
