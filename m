From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] akku: 1.1.0-unstable-2026-01-09 -> 1.1.0-unstable-2026-07-08
Date: Thu, 16 Jul 2026 19:27:16 +0000
Message-ID: <542680.patch.e6a50d4d565b@nixpkgs.nixlore.dev>
In-Reply-To: <542680@nixpkgs.nixlore.dev>
References: <542680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542680/commits/e6a50d4d565be351bf578823aedec084aa10bf0f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/akku/akku.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/akku/akku.nix b/pkgs/tools/package-management/akku/akku.nix
index a678914192b6..aa8defc28db2 100644
--- a/pkgs/tools/package-management/akku/akku.nix
+++ b/pkgs/tools/package-management/akku/akku.nix
@@ -23,13 +23,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "akku";
-  version = "1.1.0-unstable-2026-01-09";
+  version = "1.1.0-unstable-2026-07-08";
 
   src = fetchFromGitLab {
     owner = "akkuscm";
     repo = "akku";
-    rev = "5e57de0e144b283b74bc9b050a4aa6510a1cf28c";
-    sha256 = "sha256-5Z2BBfmw3UQaky/7Y8q0Xa+mOxlpOZXQvsGxErmxZSk=";
+    rev = "43bc5fb8df0fc0907568a1a072ebc48b90a43933";
+    sha256 = "sha256-42QQIcWK2dnYZ4zrOh7k8JJe14VgoNI89YYCywtpueo=";
   };
 
   nativeBuildInputs = [
