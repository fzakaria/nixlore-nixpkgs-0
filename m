From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddccontrol-db: 20260714 -> 20260729
Date: Wed, 29 Jul 2026 15:34:20 +0000
Message-ID: <547126.patch.4594dc0816cd@nixpkgs.nixlore.dev>
In-Reply-To: <547126@nixpkgs.nixlore.dev>
References: <547126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547126/commits/4594dc0816cd139c7997e31ff32584e2cc3254f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dd/ddccontrol-db/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dd/ddccontrol-db/package.nix b/pkgs/by-name/dd/ddccontrol-db/package.nix
index 49a6ffce8564..1565d69d70d4 100644
--- a/pkgs/by-name/dd/ddccontrol-db/package.nix
+++ b/pkgs/by-name/dd/ddccontrol-db/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ddccontrol-db";
-  version = "20260714";
+  version = "20260729";
 
   src = fetchFromGitHub {
     owner = "ddccontrol";
     repo = "ddccontrol-db";
     tag = finalAttrs.version;
-    sha256 = "sha256-9X22Vt1LbaVLrjFqafnPPfsKQdLPBKxQR7cz75yqML0=";
+    sha256 = "sha256-iNjeULsC1z+3lIMU80v1Tn2bwl0ejP0uNtEMBcyjaWE=";
   };
 
   nativeBuildInputs = [
