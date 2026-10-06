From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qlementine: 1.4.2 -> 1.5.2
Date: Tue, 06 Oct 2026 06:40:29 +0000
Message-ID: <570783.patch.beb8af8baae1@nixpkgs.nixlore.dev>
In-Reply-To: <570783@nixpkgs.nixlore.dev>
References: <570783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570783/commits/beb8af8baae16a7267b195050849668bcaf019d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ql/qlementine/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ql/qlementine/package.nix b/pkgs/by-name/ql/qlementine/package.nix
index 683162e95beb..6ead564dde3e 100644
--- a/pkgs/by-name/ql/qlementine/package.nix
+++ b/pkgs/by-name/ql/qlementine/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "qlementine";
-  version = "1.4.2";
+  version = "1.5.2";
 
   src = fetchFromGitHub {
     owner = "oclero";
     repo = "qlementine";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QDU+9nWt08v0IOwB+izKXNGfXNlbuP8cg8csCmWATLI=";
+    hash = "sha256-04mspsr36au+4+hzIv+PnLWzo3etaAvpc2Ga+j3POvE=";
   };
 
   nativeBuildInputs = [ cmake ];
