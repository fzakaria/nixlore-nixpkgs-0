From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxigraph: 0.5.1 -> 0.5.2
Date: Sat, 25 Oct 2025 21:09:54 +0000
Message-ID: <455618.r3380242660@nixpkgs.nixlore.dev>
In-Reply-To: <455618@nixpkgs.nixlore.dev>
References: <455618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455618#pullrequestreview-3380242660
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

As far as I can tell there were some bugfixes and some dependency version bumps.

Even the on-disk format did not change, so no need to migrate. I could just run queries on a 0.5.1 database.

On x86_64-linux I imported a dataset and ran a query. This results in the same output as the previous version.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 455618`
Commit: `e0b36839ec92ea595d5cf1fad85941c887893db4`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- oxigraph

### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- oxigraph

Reviewed-by: tnias <tnias@users.noreply.github.com>
