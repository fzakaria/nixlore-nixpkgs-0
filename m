From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] restinio: 0.7.9.1 -> 0.7.10
Date: Thu, 03 Sep 2026 11:42:54 +0000
Message-ID: <559503.patch.7523f499c309@nixpkgs.nixlore.dev>
In-Reply-To: <559503@nixpkgs.nixlore.dev>
References: <559503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559503/commits/7523f499c309ad99fb98924f92779d951cfa78ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/restinio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/restinio/package.nix b/pkgs/by-name/re/restinio/package.nix
index 9235ea04fdd7..80a1cadc16f9 100644
--- a/pkgs/by-name/re/restinio/package.nix
+++ b/pkgs/by-name/re/restinio/package.nix
@@ -21,13 +21,13 @@ assert !with_boost_asio -> asio != null;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "restinio";
-  version = "0.7.9.1";
+  version = "0.7.10";
 
   src = fetchFromGitHub {
     owner = "Stiffstream";
     repo = "restinio";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FffD8kdizt1YCYblNH2mG9Q+ybpPBRp19h+jtCbaWhk=";
+    hash = "sha256-ZI4jCMerc7RyLMfPprwef/58E0VtmSlRJQpgXgY5X48=";
   };
 
   # https://www.github.com/Stiffstream/restinio/issues/230
