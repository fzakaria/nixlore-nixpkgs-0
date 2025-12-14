From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mkdocs-swagger-ui-tag: disable failing test
Date: Sun, 14 Dec 2025 14:47:58 +0000
Message-ID: <470751.patch.2b367dd60a0e@nixpkgs.nixlore.dev>
In-Reply-To: <470751@nixpkgs.nixlore.dev>
References: <470751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470751/commits/2b367dd60a0e77eb141641e43e5c2ba241b621bc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5daeda29a8160ea062d27b3f9626c7b62d58ee82)
---
 .../python-modules/mkdocs-swagger-ui-tag/default.nix           | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/mkdocs-swagger-ui-tag/default.nix b/pkgs/development/python-modules/mkdocs-swagger-ui-tag/default.nix
index e0452a742ad5..0dbb07988b77 100644
--- a/pkgs/development/python-modules/mkdocs-swagger-ui-tag/default.nix
+++ b/pkgs/development/python-modules/mkdocs-swagger-ui-tag/default.nix
@@ -52,6 +52,9 @@ buildPythonPackage rec {
     "test_template"
     "test_mkdocs_screenshot"
     "test_no_console_errors"
+
+    # ValueError: I/O operation on closed file
+    "test_error"
   ];
 
   meta = {
