From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] koboldcpp-cuda: 1.125.1 -> 1.126.1
Date: Sun, 06 Dec 2026 06:50:43 +0000
Message-ID: <598228.patch.96ef96248735@nixpkgs.nixlore.dev>
In-Reply-To: <598228@nixpkgs.nixlore.dev>
References: <598228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598228/commits/96ef962487352072c6d7eaa58947fd4a3eb48715
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/koboldcpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
index 0c51ba8901c8..fd4765d15c48 100644
--- a/pkgs/by-name/ko/koboldcpp/package.nix
+++ b/pkgs/by-name/ko/koboldcpp/package.nix
@@ -170,13 +170,13 @@ let
 in
 effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "koboldcpp";
-  version = "1.125.1";
+  version = "1.126.1";
 
   src = fetchFromGitHub {
     owner = "LostRuins";
     repo = "koboldcpp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NG39WXu7KwXamM4BzQ+Jx1oYbNt8P9kbVZMwXpIK4Pg=";
+    hash = "sha256-GDiyf+S2Eho3jKl6DNDPe46rBfGLVj9tppBLb91kDWs=";
   };
 
   __structuredAttrs = true;
