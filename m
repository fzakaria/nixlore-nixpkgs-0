From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] colloid-cursors: 2025-07-19 -> 2026-08-10
Date: Fri, 21 Aug 2026 02:54:03 +0000
Message-ID: <554908.patch.4a2ac39b4f77@nixpkgs.nixlore.dev>
In-Reply-To: <554908@nixpkgs.nixlore.dev>
References: <554908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554908/commits/4a2ac39b4f7775e74a4738eae3f9c5701ad78c2f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/colloid-cursors/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/colloid-cursors/package.nix b/pkgs/by-name/co/colloid-cursors/package.nix
index 2939b6a03ce6..e3d497f7be68 100644
--- a/pkgs/by-name/co/colloid-cursors/package.nix
+++ b/pkgs/by-name/co/colloid-cursors/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "colloid-cursors";
-  version = "2025-07-19";
+  version = "2026-08-10";
 
   src = fetchFromGitHub {
     owner = "vinceliuice";
     repo = "Colloid-icon-theme";
     tag = finalAttrs.version;
-    hash = "sha256-x2SSaIkKm1415avO7R6TPkpghM30HmMdjMFUUyPWZsk=";
+    hash = "sha256-JNnTcHIvRf9Ymox2POjatY2gYvkPD6+nd/cN48tC6X4=";
   };
 
   installPhase = ''
