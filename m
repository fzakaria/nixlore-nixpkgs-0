From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] longcat: 0.0.20 -> 0.0.21
Date: Mon, 12 Oct 2026 20:51:11 +0000
Message-ID: <573365.patch.987ef4126478@nixpkgs.nixlore.dev>
In-Reply-To: <573365@nixpkgs.nixlore.dev>
References: <573365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573365/commits/987ef4126478987428ddbf6d75b8a9d775f0d22f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/longcat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lo/longcat/package.nix b/pkgs/by-name/lo/longcat/package.nix
index 7bc02bbb055d..4fce1db5dcec 100644
--- a/pkgs/by-name/lo/longcat/package.nix
+++ b/pkgs/by-name/lo/longcat/package.nix
@@ -6,7 +6,7 @@
 }:
 
 let
-  version = "0.0.20";
+  version = "0.0.21";
 in
 buildGoModule {
   pname = "longcat";
@@ -16,7 +16,7 @@ buildGoModule {
     owner = "mattn";
     repo = "longcat";
     tag = "v${version}";
-    hash = "sha256-PSEi5AfgP4PvAmqCvnAEfdSg5NKKjKgq4GoytZ7XR1w=";
+    hash = "sha256-2SldcqugPr1muJgSr2JfSro6wtItaXX13w/IsJHZz4Y=";
   };
 
   vendorHash = "sha256-dgQhSZEWWhS3ee9rhXVdB8toj6mGWbp3pIB2PEasy28=";
