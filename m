From: "Luc_Ren" <MAKCNM_0709@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mitra: 4.17.0 -> 5.0.0
Date: Sat, 28 Mar 2026 10:14:30 +0000
Message-ID: <504335.patch.4a6280f84def@nixpkgs.nixlore.dev>
In-Reply-To: <504335@nixpkgs.nixlore.dev>
References: <504335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504335/commits/4a6280f84defb5846ce887f154d8eee173d40825
X-GitHub-Login: LucRen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mitra/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mitra/package.nix b/pkgs/by-name/mi/mitra/package.nix
index 0e147c1981dd..b0bc0ac14843 100644
--- a/pkgs/by-name/mi/mitra/package.nix
+++ b/pkgs/by-name/mi/mitra/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mitra";
-  version = "4.17.0";
+  version = "5.0.0";
 
   src = fetchFromCodeberg {
     owner = "silverpill";
     repo = "mitra";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ysV0r0K+2ivnDg/GuqwK5HWa4/jQtopXqS9g/9wWrOw=";
+    hash = "sha256-Chn3SONSg6yhwwHcry/cO2L7/ihEco35gpRlMlQVXz8=";
   };
 
-  cargoHash = "sha256-RDMLfg+KsvfXDjsCzCn53kebBRN8/6er/LsS/BzoeU0=";
+  cargoHash = "sha256-0lXwOphoUQqe1O0KbAOl98ZbMKyG8ZZOl7NhXYwSvvQ=";
 
   # require running database
   doCheck = false;
