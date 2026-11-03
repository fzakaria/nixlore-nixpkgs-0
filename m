From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rdma-core: use the release tarball instead of pandoc
Date: Tue, 03 Nov 2026 12:35:05 +0000
Message-ID: <582669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582669
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unlike the git tree, the release tarball ships the rendered man pages, so pandoc is not needed. Pandoc pulled the Haskell package set into every NixOS evaluation. See https://github.com/NixOS/nixpkgs/issues/582653.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/582669
base-commit: 397ee8f6eddf115ca1fc09ddebc76aea9c48ef71
