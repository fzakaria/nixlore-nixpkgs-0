From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gdb-pt-dump: 0-unstable-2024-04-01 -> test_binary_images_v1
Date: Mon, 06 Oct 2025 04:00:38 +0000
Message-ID: <449016.patch.5bb83b1554c4@nixpkgs.nixlore.dev>
In-Reply-To: <449016@nixpkgs.nixlore.dev>
References: <449016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449016/commits/5bb83b1554c46dd8cc3e61e6ccaabf80efb677db
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gdb-pt-dump/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/gdb-pt-dump/default.nix b/pkgs/development/python-modules/gdb-pt-dump/default.nix
index 26bcc50a1c9f..04a6a4bf60f6 100644
--- a/pkgs/development/python-modules/gdb-pt-dump/default.nix
+++ b/pkgs/development/python-modules/gdb-pt-dump/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage {
   pname = "gdb-pt-dump";
-  version = "0-unstable-2024-04-01";
+  version = "test_binary_images_v1";
   pyproject = true;
 
   src = fetchFromGitHub {
