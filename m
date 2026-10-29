From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tqsl: 2.8.6 -> 2.8.7
Date: Thu, 29 Oct 2026 00:44:38 +0000
Message-ID: <580318.patch.f7ae9aa0f662@nixpkgs.nixlore.dev>
In-Reply-To: <580318@nixpkgs.nixlore.dev>
References: <580318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580318/commits/f7ae9aa0f6626443a67ccc6a1d44eb316125ee5f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tq/tqsl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tq/tqsl/package.nix b/pkgs/by-name/tq/tqsl/package.nix
index 618cbdee09c7..8290b6c12df8 100644
--- a/pkgs/by-name/tq/tqsl/package.nix
+++ b/pkgs/by-name/tq/tqsl/package.nix
@@ -15,11 +15,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tqsl";
-  version = "2.8.6";
+  version = "2.8.7";
 
   src = fetchurl {
     url = "https://www.arrl.org/files/file/LoTW%20Instructions/tqsl-${finalAttrs.version}.tar.gz";
-    hash = "sha256-GC5fKsNaPbi0CbRdllBea9JlrkZo7QZHVCCcS4573zc=";
+    hash = "sha256-Zm+kAnlCN8BtRz67D6TsBkIFdoIgSjpzOGxAvsLvgsc=";
   };
 
   nativeBuildInputs = [
