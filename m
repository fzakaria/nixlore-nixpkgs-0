From: "cleboost" <clement.balarot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] craft-i18n: 0-unstable-2026-11-04 -> 0-unstable-2026-11-11
Date: Fri, 13 Nov 2026 15:49:15 +0000
Message-ID: <587733.patch.fe65bd232ab0@nixpkgs.nixlore.dev>
In-Reply-To: <587733@nixpkgs.nixlore.dev>
References: <587733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587733/commits/fe65bd232ab0eb04c5f06af02f790194e5c810a7
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/craft-i18n/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cr/craft-i18n/package.nix b/pkgs/by-name/cr/craft-i18n/package.nix
index dfe6551270d9..c7cb7558b759 100644
--- a/pkgs/by-name/cr/craft-i18n/package.nix
+++ b/pkgs/by-name/cr/craft-i18n/package.nix
@@ -6,7 +6,7 @@
 
 stdenvNoCC.mkDerivation {
   pname = "craft-i18n";
-  version = "0-unstable-2026-11-04";
+  version = "0-unstable-2026-11-11";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -14,8 +14,8 @@ stdenvNoCC.mkDerivation {
   src = fetchFromGitHub {
     owner = "storytold";
     repo = "craft-i18n";
-    rev = "9d6d54d6d9ff603cc41e12e5f6ba51af3554ab66";
-    hash = "sha256-Y9/L81MircA76USE4GSbRqei8XHQhxlvov1jhkhOaB8=";
+    rev = "74e77706491d260c868bec6df686f92b90baae38";
+    hash = "sha256-DdiTpSIguH9XU5TdonpqB/CLvtpX6Bt10Sub4DL2AMs=";
   };
 
   installPhase = ''
