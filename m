From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] y509: 1.18.0 -> 1.19.0
Date: Mon, 30 Nov 2026 00:32:55 +0000
Message-ID: <595317.patch.3df93d75be7c@nixpkgs.nixlore.dev>
In-Reply-To: <595317@nixpkgs.nixlore.dev>
References: <595317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595317/commits/3df93d75be7c876428e19be9f8df9a6ba6d617d9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/y5/y509/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/y5/y509/package.nix b/pkgs/by-name/y5/y509/package.nix
index 5ef97e8ff00d..1d9b5386ef7e 100644
--- a/pkgs/by-name/y5/y509/package.nix
+++ b/pkgs/by-name/y5/y509/package.nix
@@ -10,7 +10,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "y509";
-  version = "1.18.0";
+  version = "1.19.0";
 
   __structuredAttrs = true;
 
@@ -18,7 +18,7 @@ buildGo127Module (finalAttrs: {
     owner = "dyokto";
     repo = "y509";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LMwLNkhOp8iOW6c1YioNFXYOID2oCQL+4hXxj89Qln4=";
+    hash = "sha256-oNIwMb4qBD5Cy2MKL3/6jm2HMMqmeibumY7NBJgQ5n8=";
   };
 
   vendorHash = "sha256-I1olXZCweGq/zqyQbPevWB646BKMmsKZvmE4NT7xbf8=";
