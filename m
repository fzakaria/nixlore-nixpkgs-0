From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] vencord: 1.15.10 -> 1.15.11
Date: Mon, 19 Oct 2026 10:46:51 +0000
Message-ID: <575403.c6265429863@nixpkgs.nixlore.dev>
In-Reply-To: <575403@nixpkgs.nixlore.dev>
References: <575403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575403#issuecomment-6265429863
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575403 -a vencord.tests`
Commit: [`a65287e89e33acbc8568fc72f7011686f663412e`](https://github.com/NixOS/nixpkgs/commit/a65287e89e33acbc8568fc72f7011686f663412e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a65287e89e33acbc8568fc72f7011686f663412e..pull/575403/head))
Merge: [`ebc77ce2a6babbd63db2524b5f6480055c232598`](https://github.com/NixOS/nixpkgs/commit/ebc77ce2a6babbd63db2524b5f6480055c232598)

Triggered by @ryand56 (22267679)
Logs: https://github.com/ryand56/nixpkgs-review-gha/actions/runs/39239120249/attempts/1

---
### `x86_64-linux`
:fast_forward: 1 package marked as broken and skipped:

- webcord-vencord
:white_check_mark: 4 tests built:

- vencord.tests.discord-canary
- vencord.tests.discord-development
- vencord.tests.discord-ptb
- vencord.tests.discord
:white_check_mark: 2 packages built:

- vencord-web-extension
- vencord

---
### `aarch64-linux`
:fast_forward: 5 packages marked as broken and skipped:

- vencord.tests.discord
- vencord.tests.discord-canary
- vencord.tests.discord-development
- vencord.tests.discord-ptb
- webcord-vencord
:white_check_mark: 2 packages built:

- vencord
- vencord-web-extension

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 4 tests built:

- vencord.tests.discord
- vencord.tests.discord-canary
- vencord.tests.discord-development
- vencord.tests.discord-ptb
:white_check_mark: 2 packages built:

- vencord
- vencord-web-extension
