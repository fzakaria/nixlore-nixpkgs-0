From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nsjail: 3.4 -> 3.6
Date: Thu, 05 Mar 2026 14:29:56 +0000
Message-ID: <496905.patch.65f50e65e36c@nixpkgs.nixlore.dev>
In-Reply-To: <496905@nixpkgs.nixlore.dev>
References: <496905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496905/commits/65f50e65e36cb46b145f5b638c16b3adbc2b68c1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/nsjail/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/nsjail/default.nix b/pkgs/tools/security/nsjail/default.nix
index 80c384ef7188..17abacfe3398 100644
--- a/pkgs/tools/security/nsjail/default.nix
+++ b/pkgs/tools/security/nsjail/default.nix
@@ -17,14 +17,14 @@
 
 stdenv.mkDerivation rec {
   pname = "nsjail";
-  version = "3.4";
+  version = "3.6";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "nsjail";
     rev = version;
     fetchSubmodules = true;
-    hash = "sha256-/K+qJV5Dq+my45Cpw6czdsWLtO9lnJwZTsOIRt4Iijk=";
+    hash = "sha256-4fFXPwfPErve5CkVBtjPd1In8eEDby/RhuyW952YW7Y=";
   };
 
   nativeBuildInputs = [
