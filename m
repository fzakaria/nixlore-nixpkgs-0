From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nodePackages: update docs to discourage adding new packages
Date: Sun, 30 Nov 2025 05:23:51 +0000
Message-ID: <466486.patch.ff52f8241e42@nixpkgs.nixlore.dev>
In-Reply-To: <466486@nixpkgs.nixlore.dev>
References: <466486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466486/commits/ff52f8241e4219f8864a5402e5ceccb3ce606164
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a8ea7b38dac6de7fd22d4f0c102f4f4cdb13028d)
---
 pkgs/development/node-packages/README.md | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/node-packages/README.md b/pkgs/development/node-packages/README.md
index 13d083f21d0a..8f82ad73a0fc 100644
--- a/pkgs/development/node-packages/README.md
+++ b/pkgs/development/node-packages/README.md
@@ -1,3 +1,7 @@
+> [!IMPORTANT]
+> There is currently an active project to [remove packages from `nodePackages`](https://github.com/NixOS/nixpkgs/issues/229475).
+> Please consider adding new packages using [another method](https://nixos.org/manual/nixpkgs/unstable/#javascript-tool-specific).
+
 This folder contains a generated collection of [npm packages](https://npmjs.com/) that can be installed with the Nix package manager.
 
 As a rule of thumb, the package set should only provide _end-user_ software packages, such as command-line utilities.
