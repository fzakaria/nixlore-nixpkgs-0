From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cdemu: update and backport auto updater
Date: Fri, 19 Jun 2026 01:24:13 +0000
Message-ID: <533156.r4529525421@nixpkgs.nixlore.dev>
In-Reply-To: <533156@nixpkgs.nixlore.dev>
References: <533156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533156#pullrequestreview-4529525421
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks like `highscore` breaks on aarch64.

## :x: `nixpkgs-review` result for [#533156](https://github.com/NixOS/nixpkgs/pull/533156)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`844ab1c`](https://github.com/Defelo/nixpkgs-review-gha/commit/844ab1c54c7b3c8d96fcf2c4c82185e2f2634d98))

Command: `nixpkgs-review pr 533156`
Commit: [`446af15196f72f8f3d882317717a684a118446b3`](https://github.com/NixOS/nixpkgs/commit/446af15196f72f8f3d882317717a684a118446b3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/446af15196f72f8f3d882317717a684a118446b3..pull/533156/head))
Merge: [`8beb1cee526920b906e3d9d84ee02109ff359a79`](https://github.com/NixOS/nixpkgs/commit/8beb1cee526920b906e3d9d84ee02109ff359a79)

Logs: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/27799244483/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- cdemu-client
- cdemu-daemon
- gcdemu
- highscore
- highscore-unwrapped
- image-analyzer
- libmirage

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- highscore
- highscore-unwrapped

  :white_check_mark: 5 packages built:

- cdemu-client
- cdemu-daemon
- gcdemu
- image-analyzer
- libmirage

Reviewed-by: keenanweaver <keenanweaver@users.noreply.github.com>
