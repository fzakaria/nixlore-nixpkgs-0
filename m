From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlvncc: fix license
Date: Sat, 19 Sep 2026 09:33:43 +0000
Message-ID: <564852.patch.ebf89837db4a@nixpkgs.nixlore.dev>
In-Reply-To: <564852@nixpkgs.nixlore.dev>
References: <564852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564852/commits/ebf89837db4a3976fc6468ca9ec2d7b6f774e00f
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/wl/wlvncc/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wl/wlvncc/package.nix b/pkgs/by-name/wl/wlvncc/package.nix
index b2abde634167..97f33a6c6576 100644
--- a/pkgs/by-name/wl/wlvncc/package.nix
+++ b/pkgs/by-name/wl/wlvncc/package.nix
@@ -67,7 +67,10 @@ stdenv.mkDerivation {
   meta = {
     description = "Wayland Native VNC Client";
     homepage = "https://github.com/any1/wlvncc";
-    license = lib.licenses.gpl2Only;
+    license = with lib.licenses; [
+      isc
+      gpl2Only
+    ];
     maintainers = with lib.maintainers; [ teutat3s ];
     platforms = lib.platforms.linux;
     mainProgram = "wlvncc";
