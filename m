From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] superlight: 1.0.1 -> 1.0.2
Date: Thu, 05 Nov 2026 13:05:58 +0000
Message-ID: <583608.patch.f0a245921674@nixpkgs.nixlore.dev>
In-Reply-To: <583608@nixpkgs.nixlore.dev>
References: <583608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583608/commits/f0a2459216741c12062936d91573eb0e0f39769f
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/xapp-project/superlight/compare/1.0.1...1.0.2
---
 pkgs/by-name/su/superlight/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/superlight/package.nix b/pkgs/by-name/su/superlight/package.nix
index 1495d0cbb8aa..32acf5783f6b 100644
--- a/pkgs/by-name/su/superlight/package.nix
+++ b/pkgs/by-name/su/superlight/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "superlight";
-  version = "1.0.1";
+  version = "1.0.2";
 
   src = fetchFromGitHub {
     owner = "xapp-project";
     repo = "superlight";
     tag = finalAttrs.version;
-    hash = "sha256-HgGoWUc6hhWOZjnBsWSqfmdzQ2/Q4HOoe0o+j7NTpo0=";
+    hash = "sha256-ecgAgUNbbS9vCdhd9SdM09TFHXPzHU6Jiou5xItw3tw=";
   };
 
   strictDeps = true;
