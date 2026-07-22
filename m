From: "Robert Sliwinski" <r@sliwi.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] scap-security-guide: 0.1.79 -> 0.1.81
Date: Wed, 22 Jul 2026 20:14:58 +0000
Message-ID: <544670.patch.9d8df69daf48@nixpkgs.nixlore.dev>
In-Reply-To: <544670@nixpkgs.nixlore.dev>
References: <544670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544670/commits/9d8df69daf48e85db35f15a7f4a1d6c1868728c0
X-GitHub-Login: robsliwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ComplianceAsCode/content/releases/tag/v0.1.81
---
 pkgs/by-name/sc/scap-security-guide/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scap-security-guide/package.nix b/pkgs/by-name/sc/scap-security-guide/package.nix
index 08b925509a62..c188221bc16e 100644
--- a/pkgs/by-name/sc/scap-security-guide/package.nix
+++ b/pkgs/by-name/sc/scap-security-guide/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "scap-security-guide";
-  version = "0.1.79";
+  version = "0.1.81";
 
   src = fetchFromGitHub {
     owner = "ComplianceAsCode";
     repo = "content";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GRjolHyNmgzv5ZBMaVG1mzIX9VsSXzWrgeJxegepjxc=";
+    hash = "sha256-7avUwROLJeuS2FY3WIbtYL2tyh4DRMVwL7XL4D1gJGo=";
   };
 
   postPatch = ''
