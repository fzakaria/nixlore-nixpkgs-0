From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fokus: 3.2.0 -> 3.2.1
Date: Sat, 28 Nov 2026 07:46:14 +0000
Message-ID: <594467.patch.061fbed5ee55@nixpkgs.nixlore.dev>
In-Reply-To: <594467@nixpkgs.nixlore.dev>
References: <594467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594467/commits/061fbed5ee5504a9946ca40abdf6f4e018fc2ee1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fokus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/fokus/package.nix b/pkgs/by-name/fo/fokus/package.nix
index 99d8ef063bee..b8a493c11dbb 100644
--- a/pkgs/by-name/fo/fokus/package.nix
+++ b/pkgs/by-name/fo/fokus/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fokus";
-  version = "3.2.0";
+  version = "3.2.1";
 
   src = fetchFromGitHub {
     owner = "divinae";
     repo = "focus-plasmoid";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-t8C0zLyUL2Trb7WzTm5XXgqrjsZmZ8Cxf/5C8pHXYSw=";
+    hash = "sha256-2f8eGgLXx/VTQp2E4btqzCFavlldKSirrnLccC5jsys=";
   };
 
   dontWrapQtApps = true;
