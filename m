From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-lc: 5.5.0 -> 5.9.0
Date: Sat, 19 Sep 2026 09:09:08 +0000
Message-ID: <564846.patch.03bd3fbfef70@nixpkgs.nixlore.dev>
In-Reply-To: <564846@nixpkgs.nixlore.dev>
References: <564846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564846/commits/03bd3fbfef707366462977c45fdc4ef83ccddeb7
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-lc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
index 5ed0e019a4ad..a739aef43598 100644
--- a/pkgs/by-name/aw/aws-lc/package.nix
+++ b/pkgs/by-name/aw/aws-lc/package.nix
@@ -13,13 +13,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "aws-lc";
-  version = "5.5.0";
+  version = "5.9.0";
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "aws-lc";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-VDgyzr6d0tcKEXT/Q96IKO0XDV1ATT/17rIvPgQdhO0=";
+    hash = "sha256-CHjCILEl2Y40lLddkqBG+pKAja8NMSbUe00ovaYvzQc=";
   };
 
   outputs = [
