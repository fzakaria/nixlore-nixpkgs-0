From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chirpstack-concentratord: 4.6.0 -> 4.7.0-test.1
Date: Sun, 08 Mar 2026 21:02:49 +0000
Message-ID: <498022.patch.ddbd4934bcc1@nixpkgs.nixlore.dev>
In-Reply-To: <498022@nixpkgs.nixlore.dev>
References: <498022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498022/commits/ddbd4934bcc1f7ba3afe8c30d5b21ac40961fa98
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chirpstack-concentratord/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chirpstack-concentratord/package.nix b/pkgs/by-name/ch/chirpstack-concentratord/package.nix
index 7c26df207d6a..b0a3a93fa0e5 100644
--- a/pkgs/by-name/ch/chirpstack-concentratord/package.nix
+++ b/pkgs/by-name/ch/chirpstack-concentratord/package.nix
@@ -10,16 +10,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "chirpstack-concentratord";
-  version = "4.6.0";
+  version = "4.7.0-test.1";
 
   src = fetchFromGitHub {
     owner = "chirpstack";
     repo = "chirpstack-concentratord";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-7wTXotxf9tFSyIrBqn6EVpQJpz5XAPNxJMeaYN7k/so=";
+    hash = "sha256-dV16cJrYZ40cOzvwa9w2XEFOUwbYryFftXv5qLWzVSs=";
   };
 
-  cargoHash = "sha256-QYmAFJEHLcgFuq34r9XLEwlpbzjAr4CpfluDW5MbfT0=";
+  cargoHash = "sha256-AFfnMkZLCyivgX+csOYTSeS7Pdm1VG7Zbbdf8lUSgGc=";
 
   buildInputs = [
     libloragw-2g4
