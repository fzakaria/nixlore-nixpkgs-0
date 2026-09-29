From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinyxxd: 1.3.16 -> 1.3.17
Date: Tue, 29 Sep 2026 12:48:36 +0000
Message-ID: <568246.patch.ef4b139184cf@nixpkgs.nixlore.dev>
In-Reply-To: <568246@nixpkgs.nixlore.dev>
References: <568246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568246/commits/ef4b139184cf69a975de31d6123c7a8abdf504c9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinyxxd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/tinyxxd/package.nix b/pkgs/by-name/ti/tinyxxd/package.nix
index d60c33fa9b77..f41b9b15068f 100644
--- a/pkgs/by-name/ti/tinyxxd/package.nix
+++ b/pkgs/by-name/ti/tinyxxd/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tinyxxd";
-  version = "1.3.16";
+  version = "1.3.17";
 
   src = fetchFromGitHub {
     repo = "tinyxxd";
     owner = "xyproto";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-SaxjQFQ//xxRCIx4FMx1exGGOGEKN/evgABTquL92WM=";
+    hash = "sha256-m6YQTaEhaPzV6iAMYir/PbMGiMzCBW0helOLZL0bjqQ=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
