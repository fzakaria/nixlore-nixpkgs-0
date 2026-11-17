From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] python3Packages.uvicorn: 0.51.0 -> 0.54.0
Date: Tue, 17 Nov 2026 09:42:00 +0000
Message-ID: <589427.patch.4942a0e86b92@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/4942a0e86b9235c415cd2aab2e9eef77f329c667
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Kludex/uvicorn/blob/0.54.0/docs/release-notes.md
---
 pkgs/development/python-modules/uvicorn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uvicorn/default.nix b/pkgs/development/python-modules/uvicorn/default.nix
index c12cc21886ab..8132876245a8 100644
--- a/pkgs/development/python-modules/uvicorn/default.nix
+++ b/pkgs/development/python-modules/uvicorn/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "uvicorn";
-  version = "0.51.0";
+  version = "0.54.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Kludex";
     repo = "uvicorn";
     tag = version;
-    hash = "sha256-VX5X2BY8eZc93r3zfJFhtz1vuXHvaqWB5rTj7zddSzU=";
+    hash = "sha256-tfRdlqiMQ/+LZBQyTIAY+g6szR+JWn0X7Fd1yP3dntM=";
   };
 
   outputs = [
