From: "DarkOnion0" <darkonion0@clapot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] drawio: 31.5.3 -> 31.7.0
Date: Tue, 29 Sep 2026 20:12:12 +0000
Message-ID: <568372.patch.46d694980caf@nixpkgs.nixlore.dev>
In-Reply-To: <568372@nixpkgs.nixlore.dev>
References: <568372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568372/commits/46d694980caf629db08608b9d56c1e09ff7f804a
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drawio/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dr/drawio/package.nix b/pkgs/by-name/dr/drawio/package.nix
index fc2fe30901af..586a2bd83b4c 100644
--- a/pkgs/by-name/dr/drawio/package.nix
+++ b/pkgs/by-name/dr/drawio/package.nix
@@ -15,14 +15,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "drawio";
-  version = "31.5.3";
+  version = "31.7.0";
 
   src = fetchFromGitHub {
     owner = "jgraph";
     repo = "drawio-desktop";
     rev = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-rE4gRW8+Dl9AnLjvD9FObOzQvpQU5WZgKDQFx9CFa4U=";
+    hash = "sha256-NVlG3ryjS/xoz76TI6b92j/Xclbo9Kce1rOVDv25aX8=";
   };
 
   # `@electron/fuses` tries to run `codesign` and fails. Disable and use autoSignDarwinBinariesHook instead
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   offlineCache = fetchNpmDeps {
     src = finalAttrs.src;
-    hash = "sha256-W3BWVti85LYX1RqzfNRgEQbD25a0EqXwG8hs39xc5Xs=";
+    hash = "sha256-toGjhKYJt9X6xgncEGx6wco5WJh5tUwATNVLsXI3MVs=";
   };
 
   nativeBuildInputs = [
