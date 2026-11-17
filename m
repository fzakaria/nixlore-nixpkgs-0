From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/53] dosfstools: add thunze to maintainers
Date: Tue, 17 Nov 2026 10:50:24 +0000
Message-ID: <589460.patch.ed96c60a08d7@nixpkgs.nixlore.dev>
In-Reply-To: <589460@nixpkgs.nixlore.dev>
References: <589460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589460/commits/ed96c60a08d7c13b439d5483c2523e300ae1a1b0
X-GitHub-Login: zowoq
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
