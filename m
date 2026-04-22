From: "Undying Soul" <undyingsoul.mc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] m32edit/wingedit/x32edit: add maintainer undyingsoul
Date: Wed, 22 Apr 2026 02:49:26 +0000
Message-ID: <512238.patch.d8babe3e6a2e@nixpkgs.nixlore.dev>
In-Reply-To: <512238@nixpkgs.nixlore.dev>
References: <512238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512238/commits/d8babe3e6a2e3b323a6401901bf85487a439b086
X-GitHub-Login: UndyingSoul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/midas/generic.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/midas/generic.nix b/pkgs/applications/audio/midas/generic.nix
index fdb60633f2dc..fe3665a9bc4b 100644
--- a/pkgs/applications/audio/midas/generic.nix
+++ b/pkgs/applications/audio/midas/generic.nix
@@ -79,6 +79,9 @@ stdenv.mkDerivation (finalAttrs: {
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ magnetophon ];
+    maintainers = with lib.maintainers; [
+      magnetophon
+      undyingsoul
+    ];
   };
 })
