From: "Trevor Opiyo" <driest.gravels_0j@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eas-cli: 16.23.1 -> 16.28.0
Date: Sun, 18 Jan 2026 03:50:16 +0000
Message-ID: <481219.patch.116604f47f8b@nixpkgs.nixlore.dev>
In-Reply-To: <481219@nixpkgs.nixlore.dev>
References: <481219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481219/commits/116604f47f8b348379d6c79e7646297a4fb2a2f9
X-GitHub-Login: motheki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

eas-cli: 16.23.1 -> 16.28.0

Formatting
---
 pkgs/by-name/ea/eas-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ea/eas-cli/package.nix b/pkgs/by-name/ea/eas-cli/package.nix
index 42b49c8c0576..99055b943342 100644
--- a/pkgs/by-name/ea/eas-cli/package.nix
+++ b/pkgs/by-name/ea/eas-cli/package.nix
@@ -10,18 +10,18 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "eas-cli";
-  version = "16.23.1";
+  version = "16.28.0";
 
   src = fetchFromGitHub {
     owner = "expo";
     repo = "eas-cli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-hMUDtl5lMAZzlvPdzO7J3JTw0B5/fjssuqQlg1MUO3w=";
+    hash = "sha256-/1E26CDD+vXR6/v9zOFOcJEuU/evUSVovQwnuyoV4SA=";
   };
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = finalAttrs.src + "/yarn.lock"; # Point to the root lockfile
-    hash = "sha256-ybctj6TgW9JluDIsSaNm18wUXSBPuIT45te5HoQuz5s=";
+    hash = "sha256-W2FuU4J28/qtXUa+eqirpc7bjRdL1fk6mgGxR50icYI=";
   };
 
   nativeBuildInputs = [
