From: "rucadi" <ruben.cano96@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devcontainer: fix build
Date: Fri, 27 Feb 2026 16:31:03 +0000
Message-ID: <494867.patch.61b04161908b@nixpkgs.nixlore.dev>
In-Reply-To: <494867@nixpkgs.nixlore.dev>
References: <494867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494867/commits/61b04161908ba17fecbf621b4d84ec646896bdf8
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devcontainer/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/de/devcontainer/package.nix b/pkgs/by-name/de/devcontainer/package.nix
index e60629d2117b..63b4ca0d7ddd 100644
--- a/pkgs/by-name/de/devcontainer/package.nix
+++ b/pkgs/by-name/de/devcontainer/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   fixup-yarn-lock,
   nodejs_20,
+  node-gyp,
   python3,
   makeBinaryWrapper,
   git,
@@ -39,6 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     python3
     makeBinaryWrapper
     nodejs
+    node-gyp
   ];
 
   buildPhase = ''
