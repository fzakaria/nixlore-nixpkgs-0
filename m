From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3.pkgs.rich-tables: categorize inputs
Date: Sun, 19 Apr 2026 12:36:08 +0000
Message-ID: <511378.patch.a23c6d076b34@nixpkgs.nixlore.dev>
In-Reply-To: <511378@nixpkgs.nixlore.dev>
References: <511378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511378/commits/a23c6d076b3408421c4ad4d494c307bcb2a1eb37
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rich-tables/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/rich-tables/default.nix b/pkgs/development/python-modules/rich-tables/default.nix
index 966421a7ccf6..bde88d71f265 100644
--- a/pkgs/development/python-modules/rich-tables/default.nix
+++ b/pkgs/development/python-modules/rich-tables/default.nix
@@ -2,7 +2,11 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+
+  # build-system
   poetry-core,
+
+  # dependencies
   coloraide,
   humanize,
   multimethod,
@@ -10,6 +14,8 @@
   rich,
   sqlparse,
   typing-extensions,
+
+  # passthru
   rgbxy ? null,
 }:
 buildPythonPackage (finalAttrs: {
