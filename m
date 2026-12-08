From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rimgo: 1.4.2 -> 2.1.0
Date: Tue, 08 Dec 2026 14:49:35 +0000
Message-ID: <599367.patch.a01ba05b16df@nixpkgs.nixlore.dev>
In-Reply-To: <599367@nixpkgs.nixlore.dev>
References: <599367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599367/commits/a01ba05b16dfc3ab0b9e92468889658e7767cbcd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rimgo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ri/rimgo/package.nix b/pkgs/by-name/ri/rimgo/package.nix
index aac5222d7453..74065e87a108 100644
--- a/pkgs/by-name/ri/rimgo/package.nix
+++ b/pkgs/by-name/ri/rimgo/package.nix
@@ -7,16 +7,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "rimgo";
-  version = "1.4.2";
+  version = "2.1.0";
 
   src = fetchFromCodeberg {
     owner = "rimgo";
     repo = "rimgo";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ZdGPZFhjn7jsqHcj8neOocpDweB5TeYXNPfrDw2m7uY=";
+    hash = "sha256-0c8UpYQ4Of2OuWAJHcO3d5ve/h9gdFlM0H2JQ14GAOk=";
   };
 
-  vendorHash = "sha256-/aflGVI3M1dy6/5/CkQo1wPA59cb7m1XJcoF8nTm35Y=";
+  vendorHash = "sha256-vxUImemG6rvcjoS/YResGhj45L3UoQ0b9+QBWQ2xc3k=";
 
   nativeBuildInputs = [ tailwindcss_4 ];
 
