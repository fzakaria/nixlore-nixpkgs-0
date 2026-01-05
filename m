From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.home-assistant-chip-wheels: depends on tomli
Date: Mon, 05 Jan 2026 21:52:28 +0000
Message-ID: <477291.patch.b717bc90ccfb@nixpkgs.nixlore.dev>
In-Reply-To: <477291@nixpkgs.nixlore.dev>
References: <477291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477291/commits/b717bc90ccfb904947d09b16e44cc442d916b476
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/home-assistant-chip-wheels/default.nix       | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix b/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
index 63c8c2951de7..bb1b2331e6c0 100644
--- a/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
+++ b/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
@@ -54,6 +54,7 @@
   sphinx-design,
   stdenv,
   tabulate,
+  tomli,
   tornado,
   types-pyyaml,
   types-requests,
@@ -232,6 +233,7 @@ stdenv.mkDerivation rec {
         sphinx-argparse
         sphinx-design
         tabulate
+        tomli
         tornado
         types-pyyaml
         types-requests
