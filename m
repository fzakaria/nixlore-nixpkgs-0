From: "auscaster" <auscaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] icey: init at 2.5.1
Date: Mon, 30 Mar 2026 02:27:22 +0000
Message-ID: <504863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504863
X-GitHub-Login: auscaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add Icey 2.5.1 as a C++ library package in nixpkgs. The derivation uses system dependencies and the standard `out`/`dev` output split; WebRTC remains disabled for this initial package.

The source hash is pinned to the 2.5.1 tag. Nixpkgs CI builds and evaluates the package on the pull request; a local Nix daemon is unavailable in the development environment.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/504863
base-commit: 5766763fc7dd533e13f85cfd84e14e7ce126aead
