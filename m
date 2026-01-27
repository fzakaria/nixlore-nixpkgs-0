From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qlcplus: 5.0.0 -> 5.1.0
Date: Tue, 27 Jan 2026 00:08:33 +0000
Message-ID: <484227.patch.2e3daa9d4cd5@nixpkgs.nixlore.dev>
In-Reply-To: <484227@nixpkgs.nixlore.dev>
References: <484227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484227/commits/2e3daa9d4cd52f320776b7a7ac7afaaf86d4138b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/qlcplus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/qlcplus/default.nix b/pkgs/applications/misc/qlcplus/default.nix
index decbd649ef74..839258d6312b 100644
--- a/pkgs/applications/misc/qlcplus/default.nix
+++ b/pkgs/applications/misc/qlcplus/default.nix
@@ -20,13 +20,13 @@
 
 mkDerivation rec {
   pname = "qlcplus";
-  version = "5.0.0";
+  version = "5.1.0";
 
   src = fetchFromGitHub {
     owner = "mcallegari";
     repo = "qlcplus";
     rev = "QLC+_${version}";
-    hash = "sha256-gEwcTIJhY78Ts0lUn4MVciV7sPIBkqlxPMa9I1nTHO0=";
+    hash = "sha256-UVGSmmtzNqeD+mU2nROoFqdHx79zgMPem4NHWerp3GQ=";
   };
 
   nativeBuildInputs = [
