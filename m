From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] source-han-sans: 2.004 -> 2.005
Date: Thu, 24 Jul 2025 14:54:30 +0000
Message-ID: <428086.patch.a7a5cb5c81b6@nixpkgs.nixlore.dev>
In-Reply-To: <428086@nixpkgs.nixlore.dev>
References: <428086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428086/commits/a7a5cb5c81b62ca29d024a7b09fa430a9dacb309
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/source-han/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/data/fonts/source-han/default.nix b/pkgs/data/fonts/source-han/default.nix
index 77489597a876..4dc5c06fa11c 100644
--- a/pkgs/data/fonts/source-han/default.nix
+++ b/pkgs/data/fonts/source-han/default.nix
@@ -89,9 +89,10 @@ in
   sans = makeSuperOTC {
     family = "sans";
     description = "sans-serif";
-    rev = "2.004R";
-    hash = "sha256-b1kRiprdpaf+Tp5rtTgwn34dPFQR+anTKvMqeVAbfk8=";
+    rev = "2.005R";
+    hash = "sha256-oCTPF1lJSEfNR6rkN5vLPcUwAXxwnz9QPuDtkY3ZKVI=";
     zip = ".zip";
+    prefix = "01_";
   };
 
   serif = makeSuperOTC {
@@ -112,15 +113,15 @@ in
 
   sans-vf-otf = makeVariable {
     family = "sans";
-    version = "2.004";
-    hash = "sha256-V7PE09c7h4RDS8Ij4PSI36Gy+LM+PVDi73Rcs+4DfHo=";
+    version = "2.005";
+    hash = "sha256-7/THncqTE6IpPezcX14eYRRC8WR/xPv0XjfOPEfF8aU=";
     format = "otf";
   };
 
   sans-vf-ttf = makeVariable {
     family = "sans";
-    version = "2.004";
-    hash = "sha256-mXTG/d30gUxzxkJpaH4vOawRXMSxxTXlHCvHEsfGqbc=";
+    version = "2.005";
+    hash = "sha256-CL5kjZzCiNvdcwiFflTlarINpeYxvuqZH+4ayiIQdD8=";
     format = "ttf";
   };
 
