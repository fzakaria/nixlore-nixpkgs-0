From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] vivliostyle: 11.1.0 -> 11.2.0
Date: Mon, 24 Aug 2026 09:34:22 +0000
Message-ID: <556004.patch.67b6316252ec@nixpkgs.nixlore.dev>
In-Reply-To: <556004@nixpkgs.nixlore.dev>
References: <556004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556004/commits/67b6316252ec0361492e8379cc5029f182f4e188
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vivliostyle/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vi/vivliostyle/package.nix b/pkgs/by-name/vi/vivliostyle/package.nix
index ce6cc9feee04..d2be7d205052 100644
--- a/pkgs/by-name/vi/vivliostyle/package.nix
+++ b/pkgs/by-name/vi/vivliostyle/package.nix
@@ -22,13 +22,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vivliostyle";
-  version = "11.1.0";
+  version = "11.2.0";
 
   src = fetchFromGitHub {
     owner = "vivliostyle";
     repo = "vivliostyle-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rbb/av3amlLit7OjTc+S/pf1SrxEnsENQOArgnc7k3s=";
+    hash = "sha256-AIzFccN9Q0qDe/x8gAGuVXFnzZNg9RIYB3y6Hm0mc+M=";
   };
 
   patches = [
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-WPTCLAEWmD1TY84281TJCzp+mcjMFM5Xwf02s7U+M4U=";
+    hash = "sha256-zgsbTUtkotQ07YP2JktiNRF2KLAbEdXGFzoNPwzcNjY=";
   };
 
   nativeBuildInputs = [
