From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skywalking-eyes: 0.8.0 -> 0.9.0
Date: Sat, 29 Aug 2026 21:45:08 +0000
Message-ID: <557830.patch.181639a4e01b@nixpkgs.nixlore.dev>
In-Reply-To: <557830@nixpkgs.nixlore.dev>
References: <557830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557830/commits/181639a4e01bdcaee85c2398c81e69aca1450316
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skywalking-eyes/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/skywalking-eyes/package.nix b/pkgs/by-name/sk/skywalking-eyes/package.nix
index b3776fa334c1..adba67542ca2 100644
--- a/pkgs/by-name/sk/skywalking-eyes/package.nix
+++ b/pkgs/by-name/sk/skywalking-eyes/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "skywalking-eyes";
-  version = "0.8.0";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "apache";
     repo = "skywalking-eyes";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uk/tX1AfYfy4ARzyd9IZijFYBEsfrx/DX+QsTVg3Jc4=";
+    hash = "sha256-UNR4BV2rhUBgmPOtD4F+YZMTYX7rr4Sb5ag1Rcp4nwE=";
   };
 
-  vendorHash = "sha256-sH9zV99XX7f8q7guBDkLAJ7Lr3eiQXSQ2+CGd2zphLk=";
+  vendorHash = "sha256-deO/IEu+wayL6MyCxzJ5jAnaF3IeKdgd5hBCD3+YxR0=";
 
   subPackages = [ "cmd/license-eye" ];
 
