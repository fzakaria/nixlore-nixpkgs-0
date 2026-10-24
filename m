From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wowup-cf: 2.24.0 -> 2.24.1
Date: Sat, 24 Oct 2026 23:31:39 +0000
Message-ID: <578565.patch.f3bba4bf5ea9@nixpkgs.nixlore.dev>
In-Reply-To: <578565@nixpkgs.nixlore.dev>
References: <578565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578565/commits/f3bba4bf5ea95825d4831a6a71dab750dc5f1bd0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wowup-cf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wo/wowup-cf/package.nix b/pkgs/by-name/wo/wowup-cf/package.nix
index b24b1abaf9f8..05c1e4667f07 100644
--- a/pkgs/by-name/wo/wowup-cf/package.nix
+++ b/pkgs/by-name/wo/wowup-cf/package.nix
@@ -5,12 +5,12 @@
 }:
 
 let
-  version = "2.24.0";
+  version = "2.24.1";
   pname = "wowup-cf";
 
   src = fetchurl {
     url = "https://github.com/WowUp/WowUp.CF/releases/download/v${version}/WowUp-CF-${version}.AppImage";
-    hash = "sha256-aaR58XUBA78JPk8tsDD6A+gAYJkeJHlyHiYcRD8ptCA=";
+    hash = "sha256-dK3fKTnS2jFAa3P0gI4WNjz8vbHaM7lOy+fBaD9vqxs=";
   };
 
   appimageContents = appimageTools.extract { inherit pname version src; };
