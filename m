From: "MarkRijckenberg" <markrijckenberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] Fix GitHub tag reference for hwall package
Date: Fri, 07 Aug 2026 17:05:53 +0000
Message-ID: <550241.patch.468b73f3e1f7@nixpkgs.nixlore.dev>
In-Reply-To: <550241@nixpkgs.nixlore.dev>
References: <550241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550241/commits/468b73f3e1f7f27bbc5463b6c4abecde549dd47b
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hw/hwall/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hw/hwall/package.nix b/pkgs/by-name/hw/hwall/package.nix
index 8cad4ffe6763..8d512125883b 100644
--- a/pkgs/by-name/hw/hwall/package.nix
+++ b/pkgs/by-name/hw/hwall/package.nix
@@ -10,14 +10,14 @@
   hicolor-icon-theme,
 }:
 
-rustPlatform.buildRustPackage (finalAttrs:  {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hwall";
   version = "1.0.5";
 
   src = fetchFromGitHub {
+    tag = "v${finalAttrs.version}";
     owner = "pulpul-s";
     repo = "HWall";
-    tag = ${finalAttrs.version};
     hash = "sha256-4xl4WUgfa86YWoLxD0L7zVxzMddlDvNKbCi8z8JwqKo=";
   };
 
