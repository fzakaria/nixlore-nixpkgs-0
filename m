From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.filelock: remove hyphon81 from maintainers
Date: Sat, 20 Dec 2025 10:16:30 +0000
Message-ID: <472660.patch.0ae67bd786d4@nixpkgs.nixlore.dev>
In-Reply-To: <472660@nixpkgs.nixlore.dev>
References: <472660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472660/commits/0ae67bd786d45e3d5ea69202e6a14e9d1318a130
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/filelock/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/filelock/default.nix b/pkgs/development/python-modules/filelock/default.nix
index 926bc2ad5cfd..347ef9ca5304 100644
--- a/pkgs/development/python-modules/filelock/default.nix
+++ b/pkgs/development/python-modules/filelock/default.nix
@@ -44,6 +44,6 @@ buildPythonPackage rec {
     description = "Platform independent file lock for Python";
     homepage = "https://github.com/benediktschmitt/py-filelock";
     license = lib.licenses.unlicense;
-    maintainers = with lib.maintainers; [ hyphon81 ];
+    maintainers = [ ];
   };
 }
