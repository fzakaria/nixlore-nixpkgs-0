From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gearboy: 3.8.22 -> 3.8.23
Date: Tue, 08 Dec 2026 14:38:18 +0000
Message-ID: <599361.patch.885eaed9088e@nixpkgs.nixlore.dev>
In-Reply-To: <599361@nixpkgs.nixlore.dev>
References: <599361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599361/commits/885eaed9088ed0b517ee0ca7db8605b3d697acce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gearboy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gearboy/package.nix b/pkgs/by-name/ge/gearboy/package.nix
index 361440938cb9..f4d6db8f6529 100644
--- a/pkgs/by-name/ge/gearboy/package.nix
+++ b/pkgs/by-name/ge/gearboy/package.nix
@@ -16,13 +16,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gearboy";
-  version = "3.8.22";
+  version = "3.8.23";
 
   src = fetchFromGitHub {
     owner = "drhelius";
     repo = "Gearboy";
     tag = finalAttrs.version;
-    hash = "sha256-fBmTQTkfzgCSR+I6aFCdGivQeZeXPsp+Ev1kJK+GyAU=";
+    hash = "sha256-G4UCV6BTx3vgFeFgb6q9MM3hJSqlIn412NFWEUxPD48=";
   };
 
   __structuredAttrs = true;
