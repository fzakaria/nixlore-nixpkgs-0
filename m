From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] superfile: 1.3.2 -> 1.3.3
Date: Wed, 30 Jul 2025 11:36:02 +0000
Message-ID: <429579.patch.a167470f76eb@nixpkgs.nixlore.dev>
In-Reply-To: <429579@nixpkgs.nixlore.dev>
References: <429579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429579/commits/a167470f76eb475c3a2326ffb91612fb152bc8b8
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/superfile/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/superfile/package.nix b/pkgs/by-name/su/superfile/package.nix
index 3490920389d9..24c64a9ac658 100644
--- a/pkgs/by-name/su/superfile/package.nix
+++ b/pkgs/by-name/su/superfile/package.nix
@@ -8,7 +8,7 @@
   exiftool,
 }:
 let
-  version = "1.3.2";
+  version = "1.3.3";
   tag = "v${version}";
 in
 buildGoModule {
@@ -19,7 +19,7 @@ buildGoModule {
     owner = "yorukot";
     repo = "superfile";
     inherit tag;
-    hash = "sha256-IzdaOJcwi7+8d8QpTLPJwEhffEz4h0Rdv7APOMcnTHw=";
+    hash = "sha256-A1SWsBcPtGNbSReslp5L3Gg4hy3lDSccqGxFpLfVPrk=";
   };
 
   vendorHash = "sha256-sqt0BzJW1nu6gYAhscrXlTAbwIoUY7JAOuzsenHpKEI=";
