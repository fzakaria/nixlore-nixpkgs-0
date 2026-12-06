From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaookctl: 0-unstable-2026-11-26 -> 0-unstable-2026-12-04
Date: Sun, 06 Dec 2026 21:42:20 +0000
Message-ID: <598475.patch.c0be06687866@nixpkgs.nixlore.dev>
In-Reply-To: <598475@nixpkgs.nixlore.dev>
References: <598475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598475/commits/c0be06687866e8eda4188ac5759387f1002b6f09
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yaookctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yaookctl/package.nix b/pkgs/by-name/ya/yaookctl/package.nix
index 9cf080716f2a..84bc61b1b1b0 100644
--- a/pkgs/by-name/ya/yaookctl/package.nix
+++ b/pkgs/by-name/ya/yaookctl/package.nix
@@ -6,13 +6,13 @@
 }:
 python3.pkgs.buildPythonApplication {
   pname = "yaookctl";
-  version = "0-unstable-2026-11-26";
+  version = "0-unstable-2026-12-04";
 
   src = fetchFromGitLab {
     owner = "yaook";
     repo = "yaookctl";
-    rev = "2f80e460ec2f456c17edff05260bc1984b21dd7d";
-    hash = "sha256-YxZP6wpEp9YH2cWdZBHl2fudd9Ij6Frr8B7Cw4WpIwc=";
+    rev = "a2ead214f458008f332139a514e33931bcf21b1b";
+    hash = "sha256-6UaEvQBEJsxwL9iPwaJjpakDKp6P3ssl8nFWDJ5w2x8=";
   };
 
   pyproject = true;
