From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.Agda: fix build on aarch64-darwin
Date: Tue, 22 Jul 2025 08:57:55 +0000
Message-ID: <427394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427394
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/agda/agda/issues/8016. Testers welcome, I don't have an aarch64-darwin system.

I think the evaluation failure is already in `haskell-updates`?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/427394
base-commit: f2ef2c1505237f93ea8957ba68560e0114294a3f
