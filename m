From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflared: 2026.6.1 -> 2026.7.1
Date: Sun, 12 Jul 2026 22:55:49 +0000
Message-ID: <541235.c4953105122@nixpkgs.nixlore.dev>
In-Reply-To: <541235@nixpkgs.nixlore.dev>
References: <541235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541235#issuecomment-4953105122
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 541235 -p cloudflared -p cloudflared.passthru.tests`
Commit: [`fd0e52b382090bc919347c6b17a4d2f7f94f17df`](https://github.com/NixOS/nixpkgs/commit/fd0e52b382090bc919347c6b17a4d2f7f94f17df) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fd0e52b382090bc919347c6b17a4d2f7f94f17df..pull/541235/head))
Merge: [`68d1d25ecf5452bc5da06e08db817a77f07a10a7`](https://github.com/NixOS/nixpkgs/commit/68d1d25ecf5452bc5da06e08db817a77f07a10a7)

Logs: https://github.com/ryand56/nixpkgs-review-gha/actions/runs/29212102535

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- cloudflared.passthru.tests.runs-through-wine
- cloudflared.passthru.tests.runs-through-wine64

  :white_check_mark: 3 packages built:

- cloudflared
- cloudflared.passthru.tests.refuses-to-autoupdate
- cloudflared.passthru.tests.version

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- cloudflared
- cloudflared.passthru.tests.refuses-to-autoupdate
- cloudflared.passthru.tests.version

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- cloudflared
- cloudflared.passthru.tests.refuses-to-autoupdate
- cloudflared.passthru.tests.version
