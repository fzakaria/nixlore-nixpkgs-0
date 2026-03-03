From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rst2ansi: 0.1.5-unstable-2025-02-12 -> 0.1.5
Date: Tue, 03 Mar 2026 20:10:49 +0000
Message-ID: <496321.patch.fc9a88f95c41@nixpkgs.nixlore.dev>
In-Reply-To: <496321@nixpkgs.nixlore.dev>
References: <496321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496321/commits/fc9a88f95c41e136bed59742b64f830c6cb4f231
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rst2ansi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/rst2ansi/default.nix b/pkgs/development/python-modules/rst2ansi/default.nix
index f5e3fd63d1fb..e1322b2c0793 100644
--- a/pkgs/development/python-modules/rst2ansi/default.nix
+++ b/pkgs/development/python-modules/rst2ansi/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage {
   pname = "rst2ansi";
-  version = "0.1.5-unstable-2025-02-12";
+  version = "0.1.5";
   format = "setuptools";
 
   src = fetchFromGitHub {
