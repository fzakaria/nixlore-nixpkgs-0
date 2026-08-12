From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] heimdall-proxy: 0.17.19 -> 0.17.30
Date: Wed, 12 Aug 2026 09:47:24 +0000
Message-ID: <551806.patch.4f1b4e58ae82@nixpkgs.nixlore.dev>
In-Reply-To: <551806@nixpkgs.nixlore.dev>
References: <551806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551806/commits/4f1b4e58ae82df0f6a12929c7f80e8fc3ac47c39
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/heimdall-proxy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/he/heimdall-proxy/package.nix b/pkgs/by-name/he/heimdall-proxy/package.nix
index 98f58b379f3a..feee6c0f4c72 100644
--- a/pkgs/by-name/he/heimdall-proxy/package.nix
+++ b/pkgs/by-name/he/heimdall-proxy/package.nix
@@ -4,7 +4,7 @@
   lib,
 }:
 let
-  version = "0.17.19";
+  version = "0.17.30";
 in
 buildGoModule {
   pname = "heimdall-proxy";
@@ -15,10 +15,10 @@ buildGoModule {
     owner = "dadrus";
     repo = "heimdall";
     tag = "v${version}";
-    hash = "sha256-O1qqME2k2SggvYPlqX61wQn9yeh8skqe9Fjsc/GhUPc=";
+    hash = "sha256-UzPZEUwt6XlWJjnVAc2VGKcxWYQY1ht6PzMYi0PNgP0=";
   };
 
-  vendorHash = "sha256-85Aty7bCV7sq4CDAk7CCGQuD18P1Uj1AMO191k+YAHY=";
+  vendorHash = "sha256-ySUI7nGyFAuWMwe77OBa/90P2dvPrik1kllQDgVeNDY=";
 
   tags = [ "sqlite" ];
 
