From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.proton-vpn-daemon: 0.14.1 -> 0.14.3
Date: Thu, 26 Nov 2026 21:36:10 +0000
Message-ID: <593860.patch.c509e2b919d3@nixpkgs.nixlore.dev>
In-Reply-To: <593860@nixpkgs.nixlore.dev>
References: <593860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593860/commits/c509e2b919d3a14ec1ae1d2e288cc8306f38f452
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/proton-vpn-daemon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/proton-vpn-daemon/default.nix b/pkgs/development/python-modules/proton-vpn-daemon/default.nix
index 8dde0a282766..886349e8226a 100644
--- a/pkgs/development/python-modules/proton-vpn-daemon/default.nix
+++ b/pkgs/development/python-modules/proton-vpn-daemon/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "proton-vpn-daemon";
-  version = "0.14.1";
+  version = "0.14.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ProtonVPN";
     repo = "proton-vpn-daemon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bgZgBilVRMiPPnh2EZSt8j6Jtjz2M5VdtFQVM4+5yf0=";
+    hash = "sha256-j0XNmjFfcGlMVeZGixYYkgL0I9xfN+SPvySfL4cP/5Y=";
   };
 
   build-system = [
