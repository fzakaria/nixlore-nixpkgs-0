From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apl386: 0-unstable-2024-01-10 -> 0-unstable-2025-03-11
Date: Thu, 21 Aug 2025 21:29:36 +0000
Message-ID: <435675.patch.27345cbed886@nixpkgs.nixlore.dev>
In-Reply-To: <435675@nixpkgs.nixlore.dev>
References: <435675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435675/commits/27345cbed88609d02013c44e8c1bece5c362e1f1
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apl386/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/apl386/package.nix b/pkgs/by-name/ap/apl386/package.nix
index 975307a795ba..2461cb8ce26d 100644
--- a/pkgs/by-name/ap/apl386/package.nix
+++ b/pkgs/by-name/ap/apl386/package.nix
@@ -6,13 +6,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "apl386";
-  version = "0-unstable-2024-01-10";
+  version = "0-unstable-2025-03-11";
 
   src = fetchFromGitHub {
     owner = "abrudz";
     repo = "APL386";
-    rev = "43ebc6349506b0e7ab5c49f6b08f8afe66c4d9c5";
-    hash = "sha256-MLHSYHFyI9eKdrE/yM7u4vu4Dz6riEk7XQTUuAXPfzM=";
+    rev = "c5bca014b6610ee170985c3ce32a8bb14dbd7b94";
+    hash = "sha256-5aiydx8TyJG0H0F261Xg5fGWBbAIZCtVHgWs7B6+83w=";
   };
 
   installPhase = ''
