From: "PhiliPdB" <phlpdbrn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libraw: 0.22.0 -> 0.22.1
Date: Mon, 27 Apr 2026 15:10:50 +0000
Message-ID: <514063.patch.f530873e3360@nixpkgs.nixlore.dev>
In-Reply-To: <514063@nixpkgs.nixlore.dev>
References: <514063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514063/commits/f530873e3360ba6c3bf8da19266af1f01c21ddef
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e2bbe4ff80b0b4511db7a90a9cd54cad26ea6334)
---
 pkgs/by-name/li/libraw/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libraw/package.nix b/pkgs/by-name/li/libraw/package.nix
index 7e51b324f817..7923d64d7e00 100644
--- a/pkgs/by-name/li/libraw/package.nix
+++ b/pkgs/by-name/li/libraw/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libraw";
-  version = "0.22.0";
+  version = "0.22.1";
 
   src = fetchFromGitHub {
     owner = "LibRaw";
     repo = "LibRaw";
     tag = finalAttrs.version;
-    hash = "sha256-B2+LcdC6FqKryiu8t0wBifrESTAyz/+wDQhcGj7myhE=";
+    hash = "sha256-1Q2u9v1yOzXchUGvZvbLKk506xATjMb421H2sBZURZs=";
   };
 
   outputs = [
