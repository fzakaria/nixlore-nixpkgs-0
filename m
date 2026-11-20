From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aver: 0.33.0 -> 0.36.0
Date: Fri, 20 Nov 2026 08:07:59 +0000
Message-ID: <590762.patch.acb29d7f8be7@nixpkgs.nixlore.dev>
In-Reply-To: <590762@nixpkgs.nixlore.dev>
References: <590762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590762/commits/acb29d7f8be7d300800d09fdd93f279f42c6766f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/av/aver/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/av/aver/package.nix b/pkgs/by-name/av/aver/package.nix
index ae24d4ece892..94f4d7f62905 100644
--- a/pkgs/by-name/av/aver/package.nix
+++ b/pkgs/by-name/av/aver/package.nix
@@ -10,17 +10,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "aver";
-  version = "0.33.0";
+  version = "0.36.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jasisz";
     repo = "aver";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-y9fXnXdlDD8NqcGcbI72CYMaofOHurBNWz8E+VoqewQ=";
+    hash = "sha256-OwuKW97Q/+QIBZK52p/7UXDUCGvsNfOyBl04E3aclG4=";
   };
 
-  cargoHash = "sha256-ilWcJJEqjcN/ALtm8xx58+rkXVyKg1NJKJWjJZ08/D4=";
+  cargoHash = "sha256-hFDlod4ZPhGD97hWLEFQyTHSm3P2wjaJ3vmDd23/QaY=";
 
   cargoBuildFlags = [
     "--workspace"
