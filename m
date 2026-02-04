From: "Andrea Ciceri" <andrea.ciceri@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] simpleBluez: 0.7.3 -> 0.11.0
Date: Wed, 04 Feb 2026 10:22:51 +0000
Message-ID: <486879.patch.d37558aa7ed4@nixpkgs.nixlore.dev>
In-Reply-To: <486879@nixpkgs.nixlore.dev>
References: <486879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486879/commits/d37558aa7ed4a7b46785082482ed8db453d2f67a
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simpleBluez/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/simpleBluez/package.nix b/pkgs/by-name/si/simpleBluez/package.nix
index 97ad1fe35b7d..ce34edefc01e 100644
--- a/pkgs/by-name/si/simpleBluez/package.nix
+++ b/pkgs/by-name/si/simpleBluez/package.nix
@@ -10,13 +10,13 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "simpleBluez";
 
-  version = "0.7.3";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "OpenBluetoothToolbox";
     repo = "SimpleBLE";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-CPBdPnBeQ0c3VjSX0Op6nCHF3w0MdXGULbk1aavr+LM=";
+    hash = "sha256-SWZdVWBC8udwkn195FdvsXSniMtzd8+WfnMsARLYSQ4=";
   };
 
   outputs = [
