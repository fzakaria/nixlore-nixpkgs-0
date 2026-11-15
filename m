From: "ThePhoenix" <ThePhoenix@output.zone>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openpgp-card-tools: 0.11.15 -> 0.11.16 https://codeberg.org/openpgp-card/openpgp-card-tools/compare/v0.11.15...v0.11.16
Date: Sun, 15 Nov 2026 05:19:12 +0000
Message-ID: <588473.patch.7c80dde4c2cc@nixpkgs.nixlore.dev>
In-Reply-To: <588473@nixpkgs.nixlore.dev>
References: <588473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588473/commits/7c80dde4c2cc8594fd2bc77e1b24600ce98c6f98
X-GitHub-Login: ThePhoenix44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openpgp-card-tools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openpgp-card-tools/package.nix b/pkgs/by-name/op/openpgp-card-tools/package.nix
index 125782d9c7ff..a3589ce1f98c 100644
--- a/pkgs/by-name/op/openpgp-card-tools/package.nix
+++ b/pkgs/by-name/op/openpgp-card-tools/package.nix
@@ -14,16 +14,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "openpgp-card-tools";
-  version = "0.11.15";
+  version = "0.11.16";
 
   src = fetchFromCodeberg {
     owner = "openpgp-card";
     repo = "openpgp-card-tools";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-4Cw0IvTuwxXwetwyZXQ8Y7oAgO0oI5pFQ5J5iaZZ1tc=";
+    hash = "sha256-JxWCLJcxYVJ85OqJQUjCqmaUuTzcuVVVLBURC16X/Yw=";
   };
 
-  cargoHash = "sha256-cqR48O/Vy0k7tfUYHKdhBwCTpIGDP0v/9k9N2LrTFww=";
+  cargoHash = "sha256-VbFPduOLLrAvmsBWGU1SfTYsGLwTero7hNavU32S5kU=";
 
   nativeBuildInputs = [
     installShellFiles
