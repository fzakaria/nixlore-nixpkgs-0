From: "Astrid Yu" <astrid@astrid.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] (unstable) caligula: update from v0.4.11 -> v0.5.0-rc.1
Date: Tue, 12 May 2026 04:27:14 +0000
Message-ID: <519251.patch.c2891b5641f4@nixpkgs.nixlore.dev>
In-Reply-To: <519251@nixpkgs.nixlore.dev>
References: <519251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519251/commits/c2891b5641f466c8299bc4166eb3209a2315b90c
X-GitHub-Login: ifd3f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/caligula/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/caligula/package.nix b/pkgs/by-name/ca/caligula/package.nix
index 556d5060d481..26faa8eff459 100644
--- a/pkgs/by-name/ca/caligula/package.nix
+++ b/pkgs/by-name/ca/caligula/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "caligula";
-  version = "0.4.11";
+  version = "0.5.0-rc.1";
 
   src = fetchFromGitHub {
     owner = "ifd3f";
     repo = "caligula";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-2KCP7Utb785yIn8w/Ls19UPS9ylg1PtLRki87+BD+xw=";
+    hash = "sha256-ZCnTn0s6bWczKlJZ2GtbkjJHpPiR98G3c5pjlpUvI38=";
   };
 
-  cargoHash = "sha256-C86wu2Pc9O7YM1TnnfotzzOQlnJXJe2zmsX04JyJsjA=";
+  cargoHash = "sha256-I3qMrU7iwOAR6xUE2uhi3ToeEoh3+UY93dxTFdgyH3k=";
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook
