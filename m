From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] outline: 0.87.4 -> 1.0.0-2
Date: Tue, 14 Oct 2025 05:02:33 +0000
Message-ID: <451866.patch.5127b378dbc5@nixpkgs.nixlore.dev>
In-Reply-To: <451866@nixpkgs.nixlore.dev>
References: <451866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451866/commits/5127b378dbc5ad3c3f671e8600b5b08f8f9fbf06
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/outline/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/web-apps/outline/default.nix b/pkgs/servers/web-apps/outline/default.nix
index a2f9025ba9d3..fc0b7b311ced 100644
--- a/pkgs/servers/web-apps/outline/default.nix
+++ b/pkgs/servers/web-apps/outline/default.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation rec {
   pname = "outline";
-  version = "0.87.4";
+  version = "1.0.0-2";
 
   src = fetchFromGitHub {
     owner = "outline";
     repo = "outline";
     rev = "v${version}";
-    hash = "sha256-gsQPDbKTzsXV8y8/xMxmhJM6pI+zDkx/r1Zk83ixb7k=";
+    hash = "sha256-rQOWDls47Vfjvvw+bghAdteP+4rPnxpnhrVFlBvH/FA=";
   };
 
   nativeBuildInputs = [
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${src}/yarn.lock";
-    hash = "sha256-/bWDFIGElBc1lMODKTxmSkal9c4L1iTPd521/DVYyxo=";
+    hash = "sha256-kMmOuFgCdCNl3cKkN/XMoBZ/+GHPf4iNqO0wo7BBjbs=";
   };
 
   configurePhase = ''
