From: "heliosran" <heliosran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] deepseek-harness: 0.2.1-alpha.2 -> 0.2.1-alpha.3
Date: Thu, 15 Oct 2026 07:46:29 +0000
Message-ID: <574331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574331
X-GitHub-Login: heliosran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Update deepseek-harness 0.2.1-alpha.2 -> 0.2.1-alpha.3

Routine version bump ([release notes](https://github.com/deepseek-ai/deepseek-harness/releases/tag/dsh-v0.2.1-alpha.3)).

Notable for the packaged Web profile:

- Fix false disconnects during network congestion, and lost language/theme preferences after refreshing a remote Web client.
- DeepSeek account sign-in when accessed over local HTTP.
- Detect keys and tokens in sent messages and mask them by default.
- Minimal mode can read images and auto-compact (`/compact`).

Builds and both passthru tests (`version`, `web-boot`) pass on aarch64-linux.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/574331
base-commit: 9eff724fc2b72ee1e4d8d074307c4b09dcfef7dd
