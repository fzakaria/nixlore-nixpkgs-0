From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usacloud: 1.22.8 -> 1.22.12
Date: Tue, 17 Nov 2026 19:25:55 +0000
Message-ID: <589620.patch.9cc32c7788ac@nixpkgs.nixlore.dev>
In-Reply-To: <589620@nixpkgs.nixlore.dev>
References: <589620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589620/commits/9cc32c7788ac9e3e9d8a437da94308bf405a7c54
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/usacloud/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/us/usacloud/package.nix b/pkgs/by-name/us/usacloud/package.nix
index d837f439e008..5956c6555ddf 100644
--- a/pkgs/by-name/us/usacloud/package.nix
+++ b/pkgs/by-name/us/usacloud/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "usacloud";
-  version = "1.22.8";
+  version = "1.22.12";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ buildGoModule (finalAttrs: {
     owner = "sacloud";
     repo = "usacloud";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0RXlFmH1vvm0qIvxnVJ0RBXVO2qvz8ClL5OTSfE5Ns0=";
+    hash = "sha256-CiP0KhFfCZJZ8ueuePBqcK4V8Gm0i+PQZXJ9TzyB6d4=";
   };
 
-  vendorHash = "sha256-5hMDkGvbm6x34HrhyNs2ycgNm9nW6nOIKJtKLMura0g=";
+  vendorHash = "sha256-H+SgpbuIjeAhvH4WBqMTWe+C3pucHzZW6+vJp3Dp9hg=";
 
   ldflags = [
     "-s"
