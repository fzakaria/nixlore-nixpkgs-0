From: "ryoppippi" <1560508+ryoppippi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/by-name/un/unocss-language-server/package.nix
Date: Sun, 11 Jan 2026 13:21:53 +0000
Message-ID: <479027.patch.166f43744e1b@nixpkgs.nixlore.dev>
In-Reply-To: <479027@nixpkgs.nixlore.dev>
References: <479027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479027/commits/166f43744e1bb0d323400cc4a4281f5e9ac71aff
X-GitHub-Login: ryoppippi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aliaksandr <41731334+qweered@users.noreply.github.com>
---
 pkgs/by-name/un/unocss-language-server/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unocss-language-server/package.nix b/pkgs/by-name/un/unocss-language-server/package.nix
index b28a05931321..62b26241675a 100644
--- a/pkgs/by-name/un/unocss-language-server/package.nix
+++ b/pkgs/by-name/un/unocss-language-server/package.nix
@@ -34,9 +34,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildPhase = ''
     runHook preBuild
-
+  buildPhase = ''
+    runHook preBuild
+    
     pnpm run build
-
+    
     runHook postBuild
   '';
 
