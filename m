From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zaparoo: 2.23.1 -> 2.24.0
Date: Sat, 05 Dec 2026 05:01:44 +0000
Message-ID: <597803.patch.16966d46ef08@nixpkgs.nixlore.dev>
In-Reply-To: <597803@nixpkgs.nixlore.dev>
References: <597803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597803/commits/16966d46ef08527f2a8a7424653818f071587e59
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zaparoo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/za/zaparoo/package.nix b/pkgs/by-name/za/zaparoo/package.nix
index d5ebc984eed1..3e6e10d2cc43 100644
--- a/pkgs/by-name/za/zaparoo/package.nix
+++ b/pkgs/by-name/za/zaparoo/package.nix
@@ -18,19 +18,19 @@
 
 buildGoModule (finalAttrs: {
   pname = "zaparoo";
-  version = "2.23.1";
+  version = "2.24.0";
 
   src = fetchFromGitHub {
     owner = "ZaparooProject";
     repo = "zaparoo-core";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CRsN1H63IdrukVtGWGefjOfLOqCcTEaey7w2QBlulBs=";
+    hash = "sha256-tLrvxSWRQkesJQgKgYAr6iw4B7JXpFx0cUmz6+Abu+8=";
   };
 
   patches = [
   ];
 
-  vendorHash = "sha256-Cc1FkZrH9pfm4gUKCPOxrrbbQZPJCfp8/18fn/4hSi8=";
+  vendorHash = "sha256-3Z/W3J2NijDncR8ZA95eLu7z3UdNPrNFrW4UPgKlyMg=";
 
   webUIVersion = "2.0.3";
   webUI = fetchurl {
