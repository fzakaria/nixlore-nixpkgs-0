From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lazy-imports: 1.1.0 -> 1.2.0
Date: Fri, 13 Feb 2026 22:48:53 +0000
Message-ID: <490251.patch.52b19a0ca541@nixpkgs.nixlore.dev>
In-Reply-To: <490251@nixpkgs.nixlore.dev>
References: <490251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490251/commits/52b19a0ca5411e8ee23bcc9802a6c1fb464825f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lazy-imports/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lazy-imports/default.nix b/pkgs/development/python-modules/lazy-imports/default.nix
index c5407bd3792f..d839ac69defa 100644
--- a/pkgs/development/python-modules/lazy-imports/default.nix
+++ b/pkgs/development/python-modules/lazy-imports/default.nix
@@ -11,13 +11,13 @@
 }:
 let
   pname = "lazy-imports";
-  version = "1.1.0";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "bachorp";
     repo = "lazy-imports";
     tag = version;
-    hash = "sha256-KtKqR/e0ldpsrz3dyY1ehF4cM5k7jDziiB+8uV0HEwc=";
+    hash = "sha256-3TKhPMtViebdFTR3timf0ulXMdKrpQZ22gj891xQHVI=";
   };
 in
 buildPythonPackage {
