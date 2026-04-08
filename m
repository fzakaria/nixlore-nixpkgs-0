From: "Luna Simons" <luna@bddvlpr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] packwiz: 0-unstable-2025-01-19 -> 0-unstable-2026-02-18
Date: Wed, 08 Apr 2026 08:54:34 +0000
Message-ID: <507828.patch.5b876705a675@nixpkgs.nixlore.dev>
In-Reply-To: <507828@nixpkgs.nixlore.dev>
References: <507828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507828/commits/5b876705a6751e429938d94e176daa62b25f5f63
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/packwiz/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pa/packwiz/package.nix b/pkgs/by-name/pa/packwiz/package.nix
index d2fbccbdc3e7..d67bf7e3dccf 100644
--- a/pkgs/by-name/pa/packwiz/package.nix
+++ b/pkgs/by-name/pa/packwiz/package.nix
@@ -9,17 +9,17 @@
 
 buildGoModule {
   pname = "packwiz";
-  version = "0-unstable-2025-01-19";
+  version = "0-unstable-2026-02-18";
 
   src = fetchFromGitHub {
     owner = "packwiz";
     repo = "packwiz";
-    rev = "241f24b550f6fe838913a56bdd58bac2fc53254a";
-    sha256 = "sha256-VmNsWzsFVNRciNIPUXUVos4cBdpawgN1/nPwMjNpx+0=";
+    rev = "dfd8b68a4796c763e25bad50265ea1f1233e24f1";
+    sha256 = "sha256-QK8sY7e6QHhg+GH8NiiePGFlsQBI0jjUlsgBuq1Yopc=";
   };
   passthru.updateScript = unstableGitUpdater { };
 
-  vendorHash = "sha256-krdrLQHM///dtdlfEhvSUDV2QljvxFc2ouMVQVhN7A0=";
+  vendorHash = "sha256-ChUE4hWl+UyPpbzK0GbJTD0AoBCogI7qGstga4+WujI=";
 
   nativeBuildInputs = [
     installShellFiles
