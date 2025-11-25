From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.textx: 4.2.3 -> 4.3.0
Date: Tue, 25 Nov 2025 17:31:49 +0000
Message-ID: <464995.patch.75e29cd9cbaf@nixpkgs.nixlore.dev>
In-Reply-To: <464995@nixpkgs.nixlore.dev>
References: <464995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464995/commits/75e29cd9cbaffa95fcfe87c491e610eb7707588f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/textx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/textx/default.nix b/pkgs/development/python-modules/textx/default.nix
index de1731bae72a..559327b2f579 100644
--- a/pkgs/development/python-modules/textx/default.nix
+++ b/pkgs/development/python-modules/textx/default.nix
@@ -12,14 +12,14 @@
 let
   textx = buildPythonPackage rec {
     pname = "textx";
-    version = "4.2.3";
+    version = "4.3.0";
     pyproject = true;
 
     src = fetchFromGitHub {
       owner = pname;
       repo = pname;
       tag = version;
-      hash = "sha256-2ZRu7aDDiq+EUjqYI7CxzsmPNXGmWc7DI4ocVZbj3gM=";
+      hash = "sha256-2sRMMbWJN9H34zD++9T499Y4+wv5ZSSkN6xevH2fuVs=";
     };
 
     outputs = [
