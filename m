From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awsbck: 1.0.4 -> 1.0.5
Date: Sun, 18 Oct 2026 21:36:04 +0000
Message-ID: <575753.patch.58fed69ef1e2@nixpkgs.nixlore.dev>
In-Reply-To: <575753@nixpkgs.nixlore.dev>
References: <575753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575753/commits/58fed69ef1e23d0df244da2fdeb8bd968a92762c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/awsbck/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/aw/awsbck/package.nix b/pkgs/by-name/aw/awsbck/package.nix
index d42f7f482a06..cd1873e261cb 100644
--- a/pkgs/by-name/aw/awsbck/package.nix
+++ b/pkgs/by-name/aw/awsbck/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "awsbck";
-  version = "1.0.4";
+  version = "1.0.5";
 
   src = fetchFromGitHub {
     owner = "beeb";
     repo = "awsbck";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-6idZCa96HLbvrjVlZmZsF8YD91b+hXw2qIpqqqgwNV8=";
+    hash = "sha256-wRk+zMVPMEikoyK4gp3rMKqUzHGBPSzflZa/9QTnRxQ=";
   };
 
-  cargoHash = "sha256-5PCenLDOZAFp8G9dvU/pSkJa0HnGPKfFOj/DkTb6prI=";
+  cargoHash = "sha256-njhyCY4UxTnStNKJ2m2TZgsF2EcVQdb4hyosZwRq8co=";
 
   # tests run in CI on the source repo
   doCheck = false;
