From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-secp256k1-cardano: 0.2.4 -> ac83be33
Date: Tue, 14 Jul 2026 17:57:27 +0000
Message-ID: <541896.patch.9d2289784160@nixpkgs.nixlore.dev>
In-Reply-To: <541896@nixpkgs.nixlore.dev>
References: <541896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541896/commits/9d22897841601a0922cc3ed96bc0ec849066eb88
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-secp256k1-cardano/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-secp256k1-cardano/default.nix b/pkgs/development/python-modules/python-secp256k1-cardano/default.nix
index 4204421e7fc6..2a8c7a06b745 100644
--- a/pkgs/development/python-modules/python-secp256k1-cardano/default.nix
+++ b/pkgs/development/python-modules/python-secp256k1-cardano/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-secp256k1-cardano";
-  version = "0.2.4";
+  version = "ac83be33";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "OpShin";
     repo = "python-secp256k1";
     tag = finalAttrs.version;
-    hash = "sha256-vYCg/VpuB0tR8LKT6AjAMXZGQDQkw1GjY5qIvPU1jVE=";
+    hash = "sha256-vLkHnb1McLYL3TMAk0aQF6l3MExWkX42wFmyUOPSqYU=";
   };
 
   nativeBuildInputs = [ pkg-config ];
