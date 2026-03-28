From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osquery: 5.21.0 -> 5.22.1
Date: Sat, 28 Mar 2026 16:26:01 +0000
Message-ID: <504324.r4025738796@nixpkgs.nixlore.dev>
In-Reply-To: <504324@nixpkgs.nixlore.dev>
References: <504324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504324#pullrequestreview-4025738796
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looking good, they also updated the toolchain but I'm going to manage that in a independent PR. We might be able to use our own tooling without relying on their pre-built chain.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 504324 --additional-package osquery.tests`
Commit: `cbea3a96cf263b5e011153342b69087364e93a2a`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- osquery
- osquery.tests.osquery

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
