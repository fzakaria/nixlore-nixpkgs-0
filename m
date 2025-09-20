From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xeus-zmq: 4.1.1 -> 4.1.2
Date: Sat, 20 Sep 2025 20:36:09 +0000
Message-ID: <444767.patch.6b107b862ec5@nixpkgs.nixlore.dev>
In-Reply-To: <444767@nixpkgs.nixlore.dev>
References: <444767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444767/commits/6b107b862ec56b197cf6918681f9ee3d19b0bcea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xeus-zmq/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xe/xeus-zmq/package.nix b/pkgs/by-name/xe/xeus-zmq/package.nix
index 64a96fd4514f..eda2a777bada 100644
--- a/pkgs/by-name/xe/xeus-zmq/package.nix
+++ b/pkgs/by-name/xe/xeus-zmq/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xeus-zmq";
-  version = "4.1.1";
+  version = "4.1.2";
 
   src = fetchFromGitHub {
     owner = "jupyter-xeus";
     repo = "xeus-zmq";
     tag = finalAttrs.version;
-    hash = "sha256-D/1rKU2CrDv9Y7CVluo9RnDvVGQfAbJX/iynLRdCPQA=";
+    hash = "sha256-58eJMZK3pDxW3BJHuBznXa008OBd3cvBrhLKAP5Nrrs=";
   };
 
   nativeBuildInputs = [ cmake ];
