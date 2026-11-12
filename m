From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] dosfstools: add thunze to maintainers
Date: Thu, 12 Nov 2026 15:48:27 +0000
Message-ID: <587246.patch.ed96c60a08d7@nixpkgs.nixlore.dev>
In-Reply-To: <587246@nixpkgs.nixlore.dev>
References: <587246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587246/commits/ed96c60a08d7c13b439d5483c2523e300ae1a1b0
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dosfstools/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/dosfstools/package.nix b/pkgs/by-name/do/dosfstools/package.nix
index a4f5f6a5a5f4..f8bf650e174e 100644
--- a/pkgs/by-name/do/dosfstools/package.nix
+++ b/pkgs/by-name/do/dosfstools/package.nix
@@ -64,7 +64,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/dosfstools/dosfstools";
     platforms = lib.platforms.unix;
     license = lib.licenses.gpl3Plus;
-    maintainers = [ lib.maintainers.quantenzitrone ];
+    maintainers = [
+      lib.maintainers.quantenzitrone
+      lib.maintainers.thunze
+    ];
     identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "dosfstools_project" finalAttrs.version;
   };
 })
