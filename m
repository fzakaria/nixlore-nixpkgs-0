From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.autofaiss: 2.17.0 -> 2.18.0
Date: Tue, 11 Nov 2025 03:38:32 +0000
Message-ID: <460558.patch.fcf617d73407@nixpkgs.nixlore.dev>
In-Reply-To: <460558@nixpkgs.nixlore.dev>
References: <460558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460558/commits/fcf617d73407fefd59e05a8a78acea6394c2ba01
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/autofaiss/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/autofaiss/default.nix b/pkgs/development/python-modules/autofaiss/default.nix
index 88f990cb52d8..43ef1d4f7b88 100644
--- a/pkgs/development/python-modules/autofaiss/default.nix
+++ b/pkgs/development/python-modules/autofaiss/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "autofaiss";
-  version = "2.17.0";
+  version = "2.18.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "criteo";
     repo = "autofaiss";
     tag = version;
-    hash = "sha256-pey3wrW7CDLMiPPKnmYrcSJqGuy6ecA2SE9m3Jtt6DU=";
+    hash = "sha256-XuubpTxmyKdV9nWqLTljp5cNyIwLt2BKJYcBzwPNzD8=";
   };
 
   build-system = [
