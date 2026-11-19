From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zlspectrumequalizer: 0.1.1 -> 0.1.2
Date: Thu, 19 Nov 2026 12:21:29 +0000
Message-ID: <590406.patch.cf31bea43a0c@nixpkgs.nixlore.dev>
In-Reply-To: <590406@nixpkgs.nixlore.dev>
References: <590406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590406/commits/cf31bea43a0c1bf7273581f66338272e95ca9d9a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zl/zlspectrumequalizer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zl/zlspectrumequalizer/package.nix b/pkgs/by-name/zl/zlspectrumequalizer/package.nix
index 66c0111aa17f..5ad8d5545ee1 100644
--- a/pkgs/by-name/zl/zlspectrumequalizer/package.nix
+++ b/pkgs/by-name/zl/zlspectrumequalizer/package.nix
@@ -39,7 +39,7 @@ assert lib.assertOneOf "simdTarget" simdTarget [
 ];
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "zlspectrumequalizer";
-  version = "0.1.1";
+  version = "0.1.2";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -48,7 +48,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     owner = "ZL-Audio";
     repo = "ZlSpectrumEqualizer";
     tag = finalAttrs.version;
-    hash = "sha256-EF2UKC0PDH7OUxk+z6ohf1TwKVVG7O4HUSfirLYtGC8=";
+    hash = "sha256-PRSHYyRlTbDmrdc09sGK9YB4NTlqxYEQfZd9Tdwo9Fc=";
     fetchSubmodules = true;
   };
 
