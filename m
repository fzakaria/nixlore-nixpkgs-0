From: "cvengler" <cvengler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] tor: 0.4.9.13 -> 0.4.9.14
Date: Wed, 07 Oct 2026 17:38:10 +0000
Message-ID: <571438.r5446052457@nixpkgs.nixlore.dev>
In-Reply-To: <571438@nixpkgs.nixlore.dev>
References: <571438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571438#pullrequestreview-5446052457
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested basic SOCKS5 functionality alongside a `nixpkgs-review` run on aarch64-darwin.
Works as expected.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 571438`
Commit: `76c902c5247ca5babc0833824d2c1a041bb514ea`

---
### `aarch64-darwin`

  ⏩ 1 package marked as broken and skipped:

- wahay

  ✅ 2 packages built:

- tor
- onionshare

Reviewed-by: cvengler <cvengler@users.noreply.github.com>
