From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dsda-doom: 0.30.0 -> 0.30.1
Date: Tue, 20 Oct 2026 09:44:49 +0000
Message-ID: <576314.patch.7cd0d84ffe52@nixpkgs.nixlore.dev>
In-Reply-To: <576314@nixpkgs.nixlore.dev>
References: <576314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576314/commits/7cd0d84ffe52abc971b14520dd03f55b82eab714
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/dsda-doom/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ds/dsda-doom/package.nix b/pkgs/by-name/ds/dsda-doom/package.nix
index 7f5ac05ca60d..38bd02455ecb 100644
--- a/pkgs/by-name/ds/dsda-doom/package.nix
+++ b/pkgs/by-name/ds/dsda-doom/package.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dsda-doom";
-  version = "0.30.0";
+  version = "0.30.1";
 
   src = fetchFromGitHub {
     owner = "dsda-org";
     repo = "dsda-doom";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-n44h2U3Ist8Cr+CMW2SrhMhS+/5ojBp269P4B5Wum7k=";
+    hash = "sha256-vnjXLYjWZyaBKQxrLdNgSi5ojONYKaF0O+u173/T2ug=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/prboom2";
