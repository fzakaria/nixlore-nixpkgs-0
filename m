From: "Luc_Ren" <MAKCNM_0709@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mitra: 5.0.0 -> 5.6.0
Date: Tue, 07 Jul 2026 17:41:04 +0000
Message-ID: <539338.patch.3ec14d9d061b@nixpkgs.nixlore.dev>
In-Reply-To: <539338@nixpkgs.nixlore.dev>
References: <539338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539338/commits/3ec14d9d061bde2f1317ea5b356469c359b9b5a4
X-GitHub-Login: LucRen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mitra/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mitra/package.nix b/pkgs/by-name/mi/mitra/package.nix
index b0bc0ac14843..f0bf3130d2a5 100644
--- a/pkgs/by-name/mi/mitra/package.nix
+++ b/pkgs/by-name/mi/mitra/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mitra";
-  version = "5.0.0";
+  version = "5.6.0";
 
   src = fetchFromCodeberg {
     owner = "silverpill";
     repo = "mitra";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-Chn3SONSg6yhwwHcry/cO2L7/ihEco35gpRlMlQVXz8=";
+    hash = "sha256-1G1XHLCdeETSqltrYxfxQCL4q1x7L2sqr9C2VOB9ecs=";
   };
 
-  cargoHash = "sha256-0lXwOphoUQqe1O0KbAOl98ZbMKyG8ZZOl7NhXYwSvvQ=";
+  cargoHash = "sha256-VGJ1ObOe/QQzSwRov06hkf9zkrmSmODiJUkhC2+Bcrk=";
 
   # require running database
   doCheck = false;
