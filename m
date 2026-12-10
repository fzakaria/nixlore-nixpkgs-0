From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.superbol-studio-oss: 1.0.0 -> 1.1.0
Date: Thu, 10 Dec 2026 11:46:10 +0000
Message-ID: <600306.patch.53ca3bca4476@nixpkgs.nixlore.dev>
In-Reply-To: <600306@nixpkgs.nixlore.dev>
References: <600306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600306/commits/53ca3bca447656868a967e3273748e3969a3b66f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update includes the tramabol interpreter, so add a test for it.

(cherry picked from commit 21a38331fbf8d50a29f794a2e8c7eaa8af269a08)
---
 .../extensions/ocamlpro.superbol/default.nix  |    5 +
 .../ocamlpro.superbol/package-lock.json       | 8712 +++++++++++++++++
 .../superbol-studio-oss/default.nix           |   89 +-
 .../superbol-studio-oss/hello.cbl             |    6 +
 .../update-dependencies.patch                 |   80 -
 5 files changed, 8779 insertions(+), 113 deletions(-)
 create mode 100644 pkgs/applications/editors/vscode/extensions/ocamlpro.superbol/package-lock.json
 create mode 100644 pkgs/development/ocaml-modules/superbol-studio-oss/hello.cbl

[nixlore: this patch is 347499 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/vscode/extensions/ocamlpro.superbol/default.nix b/pkgs/applications/editors/vscode/extensions/ocamlpro.superbol/default.nix
diff --git a/pkgs/applications/editors/vscode/extensions/ocamlpro.superbol/package-lock.json b/pkgs/applications/editors/vscode/extensions/ocamlpro.superbol/package-lock.json
diff --git a/pkgs/development/ocaml-modules/superbol-studio-oss/default.nix b/pkgs/development/ocaml-modules/superbol-studio-oss/default.nix
diff --git a/pkgs/development/ocaml-modules/superbol-studio-oss/hello.cbl b/pkgs/development/ocaml-modules/superbol-studio-oss/hello.cbl
diff --git a/pkgs/development/ocaml-modules/superbol-studio-oss/update-dependencies.patch b/pkgs/development/ocaml-modules/superbol-studio-oss/update-dependencies.patch

The whole patch: https://github.com/NixOS/nixpkgs/commit/53ca3bca447656868a967e3273748e3969a3b66f.patch
