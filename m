From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mobsf: 4.5.2 -> 4.5.3
Date: Mon, 21 Sep 2026 03:55:28 +0000
Message-ID: <565407.patch.3a60e0e07a1f@nixpkgs.nixlore.dev>
In-Reply-To: <565407@nixpkgs.nixlore.dev>
References: <565407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565407/commits/3a60e0e07a1f0fc8f6623dc1be06d4ff157ea08a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mobsf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/mobsf/package.nix b/pkgs/by-name/mo/mobsf/package.nix
index 7ed9418c14d6..9a3c1476fc26 100644
--- a/pkgs/by-name/mo/mobsf/package.nix
+++ b/pkgs/by-name/mo/mobsf/package.nix
@@ -54,7 +54,7 @@ let
 in
 buildPythonApplication (finalAttrs: {
   pname = "mobsf";
-  version = "4.5.2";
+  version = "4.5.3";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -62,7 +62,7 @@ buildPythonApplication (finalAttrs: {
     owner = "MobSF";
     repo = "Mobile-Security-Framework-MobSF";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zICRuK5NI0aPHSW7GAcFXAuLtrbckzRI/0RHJJmRFhw=";
+    hash = "sha256-DVyRBBiXPDkxxgcdo0rfZGeaMqCpvYynFC1vS6p7U6s=";
   };
 
   patches = [
