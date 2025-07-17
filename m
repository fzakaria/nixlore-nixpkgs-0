From: "Chan Siu Man" <siuman.chan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Bump `ibus-engines/ibus-table`: 1.17.12 -> 1.17.13
Date: Thu, 17 Jul 2025 04:05:01 +0000
Message-ID: <425988.patch.977e6742375a@nixpkgs.nixlore.dev>
In-Reply-To: <425988@nixpkgs.nixlore.dev>
References: <425988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425988/commits/977e6742375a41e5c89c01362a9b2fc509721d51
X-GitHub-Login: Chan-Siu-Man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/ibus-engines/ibus-table/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-table/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-table/default.nix
index 08e8ad917e8f..a52726edd581 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-table/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-table/default.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation rec {
   pname = "ibus-table";
-  version = "1.17.12";
+  version = "1.17.13";
 
   src = fetchFromGitHub {
     owner = "kaio";
     repo = "ibus-table";
     rev = version;
-    sha256 = "sha256-ecs99Y7NctnKTdRT9UHiDqliinvPNMHIyb5mwT7dDL8=";
+    sha256 = "sha256-Yis/KrvV2Y8t0xznCCty0KUsrEBfcFPE/aEIN1cv7mY=";
   };
 
   postPatch = ''
