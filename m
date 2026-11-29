From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.superbol-studio-oss: 1.0.0 -> 1.1.0
Date: Sun, 29 Nov 2026 02:31:22 +0000
Message-ID: <594848.patch.21a38331fbf8@nixpkgs.nixlore.dev>
In-Reply-To: <594848@nixpkgs.nixlore.dev>
References: <594848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594848/commits/21a38331fbf8d50a29f794a2e8c7eaa8af269a08
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update includes the tramabol interpreter, so add a test for it.
---
 .../extensions/ocamlpro.superbol/default.nix  |    5 +
 .../ocamlpro.superbol/package-lock.json       | 8712 +++++++++++++++++
 .../superbol-studio-oss/default.nix           |   89 +-
 .../superbol-studio-oss/hello.cbl             |    6 +
 .../update-dependencies.patch                 |   80 -
 5 files changed, 8779 insertions(+), 113 deletions(-)
 create mode 100644 pkgs/applications/editors/vscode/extensions/ocamlpro.superbol/package-lock.json
 create mode 100644 pkgs/development/ocaml-modules/superbol-studio-oss/hello.cbl

[nixlore: this patch is 347429 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/vscode/extensions/ocamlpro.superbol/default.nix b/pkgs/applications/editors/vscode/extensions/ocamlpro.superbol/default.nix
diff --git a/pkgs/applications/editors/vscode/extensions/ocamlpro.superbol/package-lock.json b/pkgs/applications/editors/vscode/extensions/ocamlpro.superbol/package-lock.json
diff --git a/pkgs/development/ocaml-modules/superbol-studio-oss/default.nix b/pkgs/development/ocaml-modules/superbol-studio-oss/default.nix
diff --git a/pkgs/development/ocaml-modules/superbol-studio-oss/hello.cbl b/pkgs/development/ocaml-modules/superbol-studio-oss/hello.cbl
diff --git a/pkgs/development/ocaml-modules/superbol-studio-oss/update-dependencies.patch b/pkgs/development/ocaml-modules/superbol-studio-oss/update-dependencies.patch

The whole patch: https://github.com/NixOS/nixpkgs/commit/21a38331fbf8d50a29f794a2e8c7eaa8af269a08.patch
