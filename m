From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freescout: 1.8.252 -> 1.8.253
Date: Sun, 22 Nov 2026 04:46:25 +0000
Message-ID: <591590.patch.9befb1bae5f1@nixpkgs.nixlore.dev>
In-Reply-To: <591590@nixpkgs.nixlore.dev>
References: <591590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591590/commits/9befb1bae5f1404a4a6d819f0f58f6f06f701172
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freescout/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freescout/package.nix b/pkgs/by-name/fr/freescout/package.nix
index 99c45502a047..d7a11160dcdb 100644
--- a/pkgs/by-name/fr/freescout/package.nix
+++ b/pkgs/by-name/fr/freescout/package.nix
@@ -7,13 +7,13 @@
 stdenv.mkDerivation (finalAttrs: {
   preferLocalBuild = true;
   pname = "freescout";
-  version = "1.8.252";
+  version = "1.8.253";
 
   src = fetchFromGitHub {
     owner = "freescout-help-desk";
     repo = "freescout";
     tag = finalAttrs.version;
-    hash = "sha256-S5wGmH5maenkVl5YqTJUTLvluf/1EyQ65ThLZ3aihPA=";
+    hash = "sha256-b1zm9eUBIQGCT+v5ENv2bXV71Rd7zDRmUF6JOc1PRus=";
   };
 
   patches = [
