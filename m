From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frp: 0.71.1 -> 0.72.0
Date: Wed, 04 Nov 2026 18:30:04 +0000
Message-ID: <583274.patch.2a0d7b810de1@nixpkgs.nixlore.dev>
In-Reply-To: <583274@nixpkgs.nixlore.dev>
References: <583274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583274/commits/2a0d7b810de185164e2c0433d6f842f511bd06c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/frp/package.nix b/pkgs/by-name/fr/frp/package.nix
index c1a9aa581ad1..9eb81e1932f4 100644
--- a/pkgs/by-name/fr/frp/package.nix
+++ b/pkgs/by-name/fr/frp/package.nix
@@ -10,15 +10,15 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "frp";
-  version = "0.71.1";
+  version = "0.72.0";
   src = fetchFromGitHub {
     owner = "fatedier";
     repo = "frp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-s+D8CL0wGfnl9xPHFQ0poIHaV55hpKHKOt/be27YJvA=";
+    hash = "sha256-5uN65zB8Gj4IL/o+DGrXfWgy0W90pr8i73iQqEsUcs0=";
   };
 
-  vendorHash = "sha256-2JLUcSfvZjwTWPbvdJbhgi6eE9m4ep+75vLpF7ILrRQ=";
+  vendorHash = "sha256-+ron+/WjoiTZrsrfZ0GkRFtYphvFGI0hIfkxMhKursk=";
 
   doCheck = false;
 
