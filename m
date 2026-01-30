From: "Trevor Opiyo" <trevoropiyo@trevoropiyo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] eas-cli: 16.28.0 -> 16.31.0
Date: Fri, 30 Jan 2026 06:49:17 +0000
Message-ID: <485247.patch.eab2d19fc174@nixpkgs.nixlore.dev>
In-Reply-To: <485247@nixpkgs.nixlore.dev>
References: <485247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485247/commits/eab2d19fc174c9632953a03c38c0cf1a1504f04e
X-GitHub-Login: motheki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/eas-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ea/eas-cli/package.nix b/pkgs/by-name/ea/eas-cli/package.nix
index 99055b943342..68ca27e3f4a8 100644
--- a/pkgs/by-name/ea/eas-cli/package.nix
+++ b/pkgs/by-name/ea/eas-cli/package.nix
@@ -10,18 +10,18 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "eas-cli";
-  version = "16.28.0";
+  version = "16.31.0";
 
   src = fetchFromGitHub {
     owner = "expo";
     repo = "eas-cli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-/1E26CDD+vXR6/v9zOFOcJEuU/evUSVovQwnuyoV4SA=";
+    hash = "sha256-/ocDPB3OtRQAjNAFrmjt+P8X4721SwUu+EecT57Lodg=";
   };
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = finalAttrs.src + "/yarn.lock"; # Point to the root lockfile
-    hash = "sha256-W2FuU4J28/qtXUa+eqirpc7bjRdL1fk6mgGxR50icYI=";
+    hash = "sha256-eCQrsWAQXxfg/QLAZ67LArQJXrOfZnOnF+K1jcg/fhQ=";
   };
 
   nativeBuildInputs = [
