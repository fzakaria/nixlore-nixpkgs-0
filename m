From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ibus-engines.table: 1.17.19 -> 1.19.1
Date: Thu, 03 Sep 2026 20:52:29 +0000
Message-ID: <559641.patch.dbd2a341cb90@nixpkgs.nixlore.dev>
In-Reply-To: <559641@nixpkgs.nixlore.dev>
References: <559641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559641/commits/dbd2a341cb9076f18010216651618c65f0c34b74
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/ibus-engines/ibus-table/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-table/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-table/default.nix
index df6374087462..abb474912751 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-table/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-table/default.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation rec {
   pname = "ibus-table";
-  version = "1.17.19";
+  version = "1.19.1";
 
   src = fetchFromGitHub {
     owner = "kaio";
     repo = "ibus-table";
     rev = version;
-    sha256 = "sha256-2Bp6gxty6Bbdq9cr6y8gHiC9FkrDxWpq0Qt/3g/r8/k=";
+    sha256 = "sha256-erC0NRR7hd8BxRlQx2pafTAxrzsXQMLsKVz1FMsTnks=";
   };
 
   postPatch = ''
