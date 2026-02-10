From: "Zirconium419122" <rasmus@liaskar.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastchess: 1.6.0-alpha -> 1.8.0-alpha
Date: Tue, 10 Feb 2026 17:03:23 +0000
Message-ID: <489142.patch.a2c3e409c096@nixpkgs.nixlore.dev>
In-Reply-To: <489142@nixpkgs.nixlore.dev>
References: <489142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489142/commits/a2c3e409c096c8f1247a0c464b409f8b9ae63b54
X-GitHub-Login: Zirconium419122
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastchess/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fastchess/package.nix b/pkgs/by-name/fa/fastchess/package.nix
index b5d8f46b6d18..cbd9621441ab 100644
--- a/pkgs/by-name/fa/fastchess/package.nix
+++ b/pkgs/by-name/fa/fastchess/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fastchess";
-  version = "1.6.0-alpha";
+  version = "1.8.0-alpha";
 
   src = fetchFromGitHub {
     owner = "Disservin";
     repo = "fastchess";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CyV9pKCqVXvgm/Lx62v6l3cr2xsVBs1iMOXAsGbpfXI=";
+    hash = "sha256-FwBsFgFNPbIL1bzQU1Uxf6JAxWKJXaJx1iZV+1hchX0=";
   };
 
   nativeBuildInputs = [
