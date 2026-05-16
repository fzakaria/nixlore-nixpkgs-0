From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pynput: 1.8.1 -> 1.8.2
Date: Sat, 16 May 2026 01:10:08 +0000
Message-ID: <520678.patch.472ff78d4595@nixpkgs.nixlore.dev>
In-Reply-To: <520678@nixpkgs.nixlore.dev>
References: <520678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520678/commits/472ff78d4595f144bc4ae123eb7d77b608d7a087
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pynput/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pynput/default.nix b/pkgs/development/python-modules/pynput/default.nix
index 52aca02491c9..22671fe18f2e 100644
--- a/pkgs/development/python-modules/pynput/default.nix
+++ b/pkgs/development/python-modules/pynput/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "pynput";
-  version = "1.8.1";
+  version = "1.8.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "moses-palmer";
     repo = "pynput";
     tag = "v${version}";
-    hash = "sha256-rOkUyreS3JqEyubQUdNLJf5lDuFassDKrQrUXKrKlgI=";
+    hash = "sha256-LoolcMYzurJrR7HR1qDO+dvLwP1l9P3+QOzI7uwLdso=";
   };
   passthru.updateScript = gitUpdater {
     rev-prefix = "v";
