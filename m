From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uosc: fix license
Date: Mon, 12 Oct 2026 15:58:25 +0000
Message-ID: <573261.patch.52eb46874fb3@nixpkgs.nixlore.dev>
In-Reply-To: <573261@nixpkgs.nixlore.dev>
References: <573261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573261/commits/52eb46874fb3a467dc0a37bf398c76a364d31edf
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/mp/mpv/scripts/uosc.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mp/mpv/scripts/uosc.nix b/pkgs/by-name/mp/mpv/scripts/uosc.nix
index 20a83301b801..82fc20731d53 100644
--- a/pkgs/by-name/mp/mpv/scripts/uosc.nix
+++ b/pkgs/by-name/mp/mpv/scripts/uosc.nix
@@ -39,7 +39,12 @@ buildLua (finalAttrs: {
   meta = {
     description = "Feature-rich minimalist proximity-based UI for MPV player";
     homepage = "https://github.com/tomasklaen/uosc";
-    license = lib.licenses.gpl3Only;
+    license =
+      with lib.licenses;
+      AND [
+        lgpl21Only
+        mit
+      ];
     maintainers = with lib.maintainers; [ apfelkuchen6 ];
   };
 })
