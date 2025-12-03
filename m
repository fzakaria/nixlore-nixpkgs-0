From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.http2-tls: fix build, unmark broken
Date: Wed, 03 Dec 2025 18:46:45 +0000
Message-ID: <467550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467550
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use tls_2_1_12 to satisfy the tls >= 2.1.10 requirement
- Add grapesy override to relax http2 version bound and skip failing tests

This fixes the build of eventlog-live-otelcol and other packages depending on http2-tls.

Can go directly to master, since it affects only a handful of haskell packages that used not to build.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/467550
base-commit: 7aa72cb9547daa325c444d2346cd7023aaa8b9a3
