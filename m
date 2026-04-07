From: "lordkekz" <lordkekz@lkekz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] eli: Add lordkekz as maintainer
Date: Tue, 07 Apr 2026 19:30:26 +0000
Message-ID: <507698.patch.c664cc4035c2@nixpkgs.nixlore.dev>
In-Reply-To: <507698@nixpkgs.nixlore.dev>
References: <507698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507698/commits/c664cc4035c244ee406f714ac489df4266fbea53
X-GitHub-Login: lordkekz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/eli/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/el/eli/package.nix b/pkgs/by-name/el/eli/package.nix
index 23d283ca5b88..8cc97376d153 100644
--- a/pkgs/by-name/el/eli/package.nix
+++ b/pkgs/by-name/el/eli/package.nix
@@ -104,7 +104,10 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://eli-project.sourceforge.net/";
     license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [ timokau ];
+    maintainers = with lib.maintainers; [
+      timokau
+      lordkekz
+    ];
     platforms = lib.platforms.linux;
   };
 })
