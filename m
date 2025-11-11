From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.yamlloader: 1.5.2 -> 1.6.0
Date: Tue, 11 Nov 2025 23:35:21 +0000
Message-ID: <460803.patch.bb1e3022bea6@nixpkgs.nixlore.dev>
In-Reply-To: <460803@nixpkgs.nixlore.dev>
References: <460803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460803/commits/bb1e3022bea6c0dba0b3146b7de106041e15a48c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yamlloader/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yamlloader/default.nix b/pkgs/development/python-modules/yamlloader/default.nix
index d2e79d4d1bf0..f2a3e33bdcfe 100644
--- a/pkgs/development/python-modules/yamlloader/default.nix
+++ b/pkgs/development/python-modules/yamlloader/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "yamlloader";
-  version = "1.5.2";
+  version = "1.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Phynix";
     repo = "yamlloader";
     tag = version;
-    hash = "sha256-SNb1iXao+TNW872qDtEldZj6S+yJxRlsnw6ye92RFSk=";
+    hash = "sha256-BByyKCCRZZYloxKKZVhSyH82I4hZNxCRqUddinRzYpE=";
   };
 
   build-system = [
