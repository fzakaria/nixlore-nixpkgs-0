From: "Mario" <2067324+mariolopjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] meta.maintainers: add mariolopjr
Date: Sun, 21 Dec 2025 17:10:49 +0000
Message-ID: <473022.patch.28ac6ee21298@nixpkgs.nixlore.dev>
In-Reply-To: <473022@nixpkgs.nixlore.dev>
References: <473022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473022/commits/28ac6ee21298f965ad26789bf54fcf371e5c901c
X-GitHub-Login: mariolopjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/asus-ec-sensors/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/asus-ec-sensors/default.nix b/pkgs/os-specific/linux/asus-ec-sensors/default.nix
index a63e198438c6..673bd579f716 100644
--- a/pkgs/os-specific/linux/asus-ec-sensors/default.nix
+++ b/pkgs/os-specific/linux/asus-ec-sensors/default.nix
@@ -35,7 +35,10 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/zeule/asus-ec-sensors";
     license = lib.licenses.gpl2Only;
     platforms = [ "x86_64-linux" ];
-    maintainers = with lib.maintainers; [ nickhu ];
+    maintainers = with lib.maintainers; [
+      nickhu
+      mariolopjr
+    ];
     broken = kernel.kernelOlder "5.11";
   };
 }
