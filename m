From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaookctl: 0-unstable-2026-10-08 -> 0-unstable-2026-11-26
Date: Thu, 26 Nov 2026 19:47:44 +0000
Message-ID: <593791.patch.d69e355d28f3@nixpkgs.nixlore.dev>
In-Reply-To: <593791@nixpkgs.nixlore.dev>
References: <593791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593791/commits/d69e355d28f3f82b43f7d73ec19dfd37cd2cebdd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yaookctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yaookctl/package.nix b/pkgs/by-name/ya/yaookctl/package.nix
index 5da8369677ea..9cf080716f2a 100644
--- a/pkgs/by-name/ya/yaookctl/package.nix
+++ b/pkgs/by-name/ya/yaookctl/package.nix
@@ -6,13 +6,13 @@
 }:
 python3.pkgs.buildPythonApplication {
   pname = "yaookctl";
-  version = "0-unstable-2026-10-08";
+  version = "0-unstable-2026-11-26";
 
   src = fetchFromGitLab {
     owner = "yaook";
     repo = "yaookctl";
-    rev = "e859efaeb2168edd10b3ebf4895b47c475cd09f5";
-    hash = "sha256-417m1kW9vSmEiFAl4R0aXdTktpIgm+iA85na9r3uZtE=";
+    rev = "2f80e460ec2f456c17edff05260bc1984b21dd7d";
+    hash = "sha256-YxZP6wpEp9YH2cWdZBHl2fudd9Ij6Frr8B7Cw4WpIwc=";
   };
 
   pyproject = true;
