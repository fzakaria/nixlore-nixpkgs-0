From: "0xeae3f7c0" <0xeae3f7c0@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] has: 1.5.0 -> 1.5.2
Date: Fri, 15 Aug 2025 14:17:44 +0000
Message-ID: <433991.patch.7b58b7c2d309@nixpkgs.nixlore.dev>
In-Reply-To: <433991@nixpkgs.nixlore.dev>
References: <433991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433991/commits/7b58b7c2d3094a2026c1a3a6cbd243a7f519b79c
X-GitHub-Login: 0xeae3f7c0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/has/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/has/package.nix b/pkgs/by-name/ha/has/package.nix
index 47c9dd21f648..90790569923c 100644
--- a/pkgs/by-name/ha/has/package.nix
+++ b/pkgs/by-name/ha/has/package.nix
@@ -6,13 +6,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "has";
-  version = "1.5.0";
+  version = "1.5.2";
 
   src = fetchFromGitHub {
     owner = "kdabir";
     repo = "has";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-TL8VwFx2tf+GkBwz0ILQg0pwcLJSTky57Wx9OW5+lS4=";
+    hash = "sha256-sqpKI9RHo0VlGUNU71mIzw4LzExji2FN2FBOAIVo4jI=";
   };
 
   dontBuild = true;
