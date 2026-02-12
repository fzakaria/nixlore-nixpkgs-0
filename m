From: "Trevor Opiyo" <trevoropiyo@trevoropiyo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] eas-cli: 16.32.0 -> 18.0.1
Date: Thu, 12 Feb 2026 14:48:49 +0000
Message-ID: <489808.patch.22ec4bb90a53@nixpkgs.nixlore.dev>
In-Reply-To: <489808@nixpkgs.nixlore.dev>
References: <489808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489808/commits/22ec4bb90a53863be419c5fd01e15fa69268b156
X-GitHub-Login: motheki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/eas-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ea/eas-cli/package.nix b/pkgs/by-name/ea/eas-cli/package.nix
index 68020250b2f4..f300fb6941ef 100644
--- a/pkgs/by-name/ea/eas-cli/package.nix
+++ b/pkgs/by-name/ea/eas-cli/package.nix
@@ -10,18 +10,18 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "eas-cli";
-  version = "16.32.0";
+  version = "18.0.1";
 
   src = fetchFromGitHub {
     owner = "expo";
     repo = "eas-cli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-FP3vZKiJeQmIh2zEMWJcgsJJfUI+YhB9IyQlfnbl7ys=";
+    hash = "sha256-uMFIrPXwdTjuW3DhrWP+RToTFqaiCOed/uuK4OZUIPY=";
   };
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = finalAttrs.src + "/yarn.lock"; # Point to the root lockfile
-    hash = "sha256-IG13BEOH7BUi1HTcXebMQjXZJgIaWJ7hgX3GcmRB8hA=";
+    hash = "sha256-wJ3j0IhlrP0+mCFs1gJf25r5OVWiAlJwoC4usPDMATk=";
   };
 
   nativeBuildInputs = [
