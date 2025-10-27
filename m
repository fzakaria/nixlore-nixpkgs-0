From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slade-unstable: 3.2.8-unstable-2025-10-21 -> 3.2.8-unstable-2025-10-25
Date: Mon, 27 Oct 2025 22:59:59 +0000
Message-ID: <456314.patch.159e5acf079b@nixpkgs.nixlore.dev>
In-Reply-To: <456314@nixpkgs.nixlore.dev>
References: <456314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456314/commits/159e5acf079b6999ba31f922fb6541118129cb49
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slade-unstable/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sl/slade-unstable/package.nix b/pkgs/by-name/sl/slade-unstable/package.nix
index 3d4027fd860b..ed86e1b0feeb 100644
--- a/pkgs/by-name/sl/slade-unstable/package.nix
+++ b/pkgs/by-name/sl/slade-unstable/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation {
   pname = "slade";
-  version = "3.2.8-unstable-2025-10-21";
+  version = "3.2.8-unstable-2025-10-25";
 
   src = fetchFromGitHub {
     owner = "sirjuddington";
     repo = "SLADE";
-    rev = "fb7cc161a6886c12c5120e30190a7813c6c16b62";
-    hash = "sha256-skJpcxLSInAzBHGtxdTWAqocXQKKQY7vJfUx8ZAlMqc=";
+    rev = "d473699512b6d41bc9e58c8e6df3b8f24156f3b4";
+    hash = "sha256-y5MB5BytWfcRe8orPwqZrObRKilCWz9eITxhQmgVmHc=";
   };
 
   nativeBuildInputs = [
