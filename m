From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] regsync: 0.11.7 -> 0.12.0
Date: Fri, 04 Dec 2026 03:16:59 +0000
Message-ID: <597315.patch.d6ddfbb7355f@nixpkgs.nixlore.dev>
In-Reply-To: <597315@nixpkgs.nixlore.dev>
References: <597315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597315/commits/d6ddfbb7355fceed06db2b5e55fcce804bf009c5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/regclient/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/regclient/package.nix b/pkgs/by-name/re/regclient/package.nix
index 15e4dbdf50d7..22057b941ab1 100644
--- a/pkgs/by-name/re/regclient/package.nix
+++ b/pkgs/by-name/re/regclient/package.nix
@@ -19,15 +19,15 @@ in
 
 buildGoModule (finalAttrs: {
   pname = "regclient";
-  version = "0.11.7";
+  version = "0.12.0";
 
   src = fetchFromGitHub {
     owner = "regclient";
     repo = "regclient";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-LYcaNj8Q7//KwM7/1ZBPbeqIKYWJKX26B2ZbMl67Q/0=";
+    sha256 = "sha256-okj9qlKZhd400RXM1S7JhwOgwYhTTw/30iAMgUupbig=";
   };
-  vendorHash = "sha256-GwxnXYCIunp8RS1H55mbYZ/WnsDSFCEUWUowEHFedMM=";
+  vendorHash = "sha256-ZpC3qmPc5FqzwZakaM2I89wjqa5pfKKGRQ53bGi+5fg=";
 
   outputs = [ "out" ] ++ bins;
 
