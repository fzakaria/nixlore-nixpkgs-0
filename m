From: "erikgoldenstein" <erikgoldenstein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] silverbullet: 2.10.0 -> 2.11.0
Date: Sat, 19 Sep 2026 20:57:34 +0000
Message-ID: <565044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565044
X-GitHub-Login: erikgoldenstein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Silverbullet 2.10.0 -> 2.11.0.

The upstream 2.11.0 source changed build/version.ts, so the existing deterministic version patch was rebased with the smallest necessary context change. Source, npm, and Cargo hashes were updated.

## Things done
- Built on platform:
  - [x] x86_64-linux
- Tested:
  - [x] Package build and install-time version check
  - [x] Upstream unit and integration tests
  - [x] Basic binary functionality

---
GitHub: https://github.com/NixOS/nixpkgs/pull/565044
base-commit: 574bdd5986562365e81c6a08a30fa846a651e88f
