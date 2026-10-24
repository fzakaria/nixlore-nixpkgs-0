From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuxbox: 3.6.0 -> 3.7.0
Date: Sat, 24 Oct 2026 17:23:46 +0000
Message-ID: <578399.patch.fe9e7ee316dc@nixpkgs.nixlore.dev>
In-Reply-To: <578399@nixpkgs.nixlore.dev>
References: <578399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578399/commits/fe9e7ee316dc0c90a6214667d71eeed3fb8ecc36
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuxbox/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tu/tuxbox/package.nix b/pkgs/by-name/tu/tuxbox/package.nix
index 60e9d503bffe..af23c36facd0 100644
--- a/pkgs/by-name/tu/tuxbox/package.nix
+++ b/pkgs/by-name/tu/tuxbox/package.nix
@@ -5,14 +5,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "tuxbox";
-  version = "3.6.0";
+  version = "3.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AndyCappDev";
     repo = "tuxbox";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EVVYS0XC5SavEFti9HFVkDv025je5GBGqH+5dq2foME=";
+    hash = "sha256-A4tGWIs31v1Gv7rKRIU3YNpNoHL3SdxbuR4XgvSRkNc=";
   };
 
   build-system = [ python3Packages.setuptools ];
