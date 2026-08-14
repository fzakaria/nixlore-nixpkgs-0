From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xcpc: 0.52.1 -> 0.53.0
Date: Fri, 14 Aug 2026 15:10:28 +0000
Message-ID: <552674.patch.568a231b0a82@nixpkgs.nixlore.dev>
In-Reply-To: <552674@nixpkgs.nixlore.dev>
References: <552674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552674/commits/568a231b0a8221eb34379c31838498f70ded4a49
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xc/xcpc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xc/xcpc/package.nix b/pkgs/by-name/xc/xcpc/package.nix
index 67293854b9e1..c0708872f15c 100644
--- a/pkgs/by-name/xc/xcpc/package.nix
+++ b/pkgs/by-name/xc/xcpc/package.nix
@@ -11,14 +11,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "0.52.1";
+  version = "0.53.0";
   pname = "xcpc";
 
   src = fetchFromGitHub {
     owner = "ponceto";
     repo = "xcpc-emulator";
     rev = "xcpc-${finalAttrs.version}";
-    hash = "sha256-N4UfnCbebaAhx0490niMov/JqlrXt5goblWbW0ajkcc=";
+    hash = "sha256-v4ReecpOynlGFNax+Z0Vng5wqvT92fdPr2fSZfbDeRU=";
   };
 
   nativeBuildInputs = [
