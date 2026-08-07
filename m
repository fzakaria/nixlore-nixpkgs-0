From: "Jennifer Graul" <jgraul@relaix.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fastnetmon-advanced: add netali to maintainers
Date: Fri, 07 Aug 2026 08:03:22 +0000
Message-ID: <550109.patch.718031ff9e02@nixpkgs.nixlore.dev>
In-Reply-To: <550109@nixpkgs.nixlore.dev>
References: <550109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550109/commits/718031ff9e0260a92cb8e23bf91ba060709c4f78
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 68aef01d2e55a47f301afb3f89d5b2f8fa4783ea)
---
 pkgs/by-name/fa/fastnetmon-advanced/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/fastnetmon-advanced/package.nix b/pkgs/by-name/fa/fastnetmon-advanced/package.nix
index 6e625f567ade..720ff4c03852 100644
--- a/pkgs/by-name/fa/fastnetmon-advanced/package.nix
+++ b/pkgs/by-name/fa/fastnetmon-advanced/package.nix
@@ -62,7 +62,10 @@ stdenv.mkDerivation rec {
     homepage = "https://fastnetmon.com";
     changelog = "https://github.com/FastNetMon/fastnetmon-advanced-releases/releases/tag/v${version}";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    maintainers = with lib.maintainers; [ yureka-wdz ];
+    maintainers = with lib.maintainers; [
+      yureka-wdz
+      netali
+    ];
     license = lib.licenses.unfree;
     platforms = [ "x86_64-linux" ];
   };
