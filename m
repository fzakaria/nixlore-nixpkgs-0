From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxigraph: 0.5.2 -> 0.5.3
Date: Fri, 19 Dec 2025 20:16:17 +0000
Message-ID: <472488.r3599956968@nixpkgs.nixlore.dev>
In-Reply-To: <472488@nixpkgs.nixlore.dev>
References: <472488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472488#pullrequestreview-3599956968
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems to work fine.

I successfully migrated an old database, imported a TTL dataset into a database, and ran basic queries on both. This was done on a `x86_64-linux` machine.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 472488`
Commit: `14d03e2d98bd5c2f030735e40b7617b687e29ccd`

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- oxigraph

### `x86_64-linux`

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- oxigraph

Reviewed-by: tnias <tnias@users.noreply.github.com>
