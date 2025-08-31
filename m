From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecm: fix build via `-enable-gmp-cflags=false`
Date: Sun, 31 Aug 2025 18:21:02 +0000
Message-ID: <437237.r3171741407@nixpkgs.nixlore.dev>
In-Reply-To: <437237@nixpkgs.nixlore.dev>
References: <437237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437237#pullrequestreview-3171741407
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The failure in sage is a patch that does not apply cleanly; unrelated to ecm.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 437237`
Commit: `6ea6f7bcb27119e223996d7b2ada72108996ce6f`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- sage
- sageWithDoc

  :white_check_mark: 5 packages built:

- ecm
- giac
- giac-with-xcas
- giac.doc
- msieve

Reviewed-by: panicgh <panicgh@users.noreply.github.com>
