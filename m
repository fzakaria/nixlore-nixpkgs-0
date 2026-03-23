From: "Franco Biasin" <franconbiasin+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ghidra-bin: 12.0.2 -> 12.0.4
Date: Mon, 23 Mar 2026 23:18:08 +0000
Message-ID: <502853.patch.ff7a738c4871@nixpkgs.nixlore.dev>
In-Reply-To: <502853@nixpkgs.nixlore.dev>
References: <502853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502853/commits/ff7a738c487155e4c2d3d86f738ed59d2702e620
X-GitHub-Login: frankitox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ghidra/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/ghidra/default.nix b/pkgs/tools/security/ghidra/default.nix
index da616e1ded35..3902de8c3c67 100644
--- a/pkgs/tools/security/ghidra/default.nix
+++ b/pkgs/tools/security/ghidra/default.nix
@@ -28,11 +28,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "ghidra";
-  version = "12.0.2";
-  versiondate = "20260129";
+  version = "12.0.4";
+  versiondate = "20260303";
   src = fetchzip {
     url = "https://github.com/NationalSecurityAgency/ghidra/releases/download/Ghidra_${version}_build/ghidra_${version}_PUBLIC_${versiondate}.zip";
-    hash = "sha256-E2edj1psLK1hrKCDcjQbQZaYls8iq5ZG3vdwSUUJts8=";
+    hash = "sha256-O+Y1k1fRVTZVJMBA62gyqWw0KZOwrBqqRC3dlhQHbhY=";
   };
 
   nativeBuildInputs = [
