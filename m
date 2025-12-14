From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asleap: 0-unstable-2020-11-28 -> 0-unstable-2021-06-20
Date: Sun, 14 Dec 2025 13:36:16 +0000
Message-ID: <470733.patch.d418fe008320@nixpkgs.nixlore.dev>
In-Reply-To: <470733@nixpkgs.nixlore.dev>
References: <470733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470733/commits/d418fe008320d0ce06ea33fb3548aaa86e04f52d
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asleap/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/as/asleap/package.nix b/pkgs/by-name/as/asleap/package.nix
index 605d1dc0ee4f..91b27c56e6c6 100644
--- a/pkgs/by-name/as/asleap/package.nix
+++ b/pkgs/by-name/as/asleap/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation {
   pname = "asleap";
-  version = "0-unstable-2020-11-28";
+  version = "0-unstable-2021-06-20";
 
   src = fetchFromGitHub {
-    owner = "joswr1ght";
+    owner = "zackw";
     repo = "asleap";
-    rev = "254acabba34cb44608c9d2dcf7a147553d3d5ba3";
-    hash = "sha256-MQjPup3EX7DCXY/zyroTj/+U2GIq12+VQQJD0gru7C8=";
+    rev = "eb3bd42098cba42b65f499c9d8c73d890861b94f";
+    hash = "sha256-S6jS0cg9tHSfmP6VHyISkXJxczhPx3HDdxT46c+YmE8=";
   };
 
   buildInputs = [
@@ -34,7 +34,9 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
-  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch=zack/no-external-crypto" ];
+  };
 
   meta = {
     homepage = "https://github.com/zackw/asleap";
