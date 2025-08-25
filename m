From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.posix-ipc: 1.1.1 -> 1.3.0
Date: Mon, 25 Aug 2025 17:20:52 +0000
Message-ID: <436824.patch.347d9252d4fd@nixpkgs.nixlore.dev>
In-Reply-To: <436824@nixpkgs.nixlore.dev>
References: <436824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436824/commits/347d9252d4fdf5c48c04c70d802aa0685a1259d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/posix-ipc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/posix-ipc/default.nix b/pkgs/development/python-modules/posix-ipc/default.nix
index 6c78fc34830d..3612880c2103 100644
--- a/pkgs/development/python-modules/posix-ipc/default.nix
+++ b/pkgs/development/python-modules/posix-ipc/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage rec {
   pname = "posix-ipc";
-  version = "1.1.1";
+  version = "1.3.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "osvenskan";
     repo = "posix_ipc";
     rev = "rel${version}";
-    hash = "sha256-xK5CkThqVFVMIxBtgUfHIRNRfmBxKa/DWBYQg7QHl/M=";
+    hash = "sha256-icytv2Cv7rVmlSARtx9ld5Kgo+Xba5fHUUjeKAUnGDM=";
   };
 
   pythonImportsCheck = [ "posix_ipc" ];
