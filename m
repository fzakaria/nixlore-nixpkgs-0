From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] biblatex-check: 1.0.2 -> 1.1.0
Date: Sat, 05 Dec 2026 15:31:04 +0000
Message-ID: <597972.patch.98f97f2b8997@nixpkgs.nixlore.dev>
In-Reply-To: <597972@nixpkgs.nixlore.dev>
References: <597972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597972/commits/98f97f2b89970ad5ac7ca350f4c43c4c4a6f6639
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/biblatex-check/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/biblatex-check/package.nix b/pkgs/by-name/bi/biblatex-check/package.nix
index 5d24aa0f218f..511df9cc2a56 100644
--- a/pkgs/by-name/bi/biblatex-check/package.nix
+++ b/pkgs/by-name/bi/biblatex-check/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "biblatex-check";
-  version = "1.0.2";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "Pezmc";
     repo = "BibLatex-Check";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-8oHX56+kRWWl8t22DqLAFinjPngRMo3vXxXuVXBwutM=";
+    sha256 = "sha256-JBrmJHkCU20oE5+ifmE0OGqroisiDyHuzAL83MM1bMQ=";
   };
 
   buildInputs = [ python3 ];
