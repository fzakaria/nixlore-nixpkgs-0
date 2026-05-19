From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-slack: 26.04 -> 26.05
Date: Tue, 19 May 2026 11:24:13 +0000
Message-ID: <521519.r4318427973@nixpkgs.nixlore.dev>
In-Reply-To: <521519@nixpkgs.nixlore.dev>
References: <521519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521519#pullrequestreview-4318427973
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@SuperSandro2000 due to CVEs in dependency it has to be built with `allowInsecurePredicate = true` for `nixpkgs-review` to pass. The binary seems OK.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 521519 --extra-nixpkgs-config '{ allowInsecurePredicate = x: true; }'`
Commit: `1fc6937c3d849832e1f332a912fc14e5f97dee50`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mautrix-slack

Reviewed-by: BonusPlay <BonusPlay@users.noreply.github.com>
