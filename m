From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boring: 0.18.2 -> 0.18.3
Date: Wed, 09 Dec 2026 22:21:32 +0000
Message-ID: <600055.patch.c40071b9786b@nixpkgs.nixlore.dev>
In-Reply-To: <600055@nixpkgs.nixlore.dev>
References: <600055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600055/commits/c40071b9786bea3d7d6b782fec2c67da1ed59086
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boring/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/boring/package.nix b/pkgs/by-name/bo/boring/package.nix
index 26b4fc9558ec..eee2de6d20ef 100644
--- a/pkgs/by-name/bo/boring/package.nix
+++ b/pkgs/by-name/bo/boring/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "boring";
-  version = "0.18.2";
+  version = "0.18.3";
 
   src = fetchFromGitHub {
     owner = "alebeck";
     repo = "boring";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KWdlvB6vPP3pOzj/pe12cvQaRic6osg5NX2rrj0x8jo=";
+    hash = "sha256-u+auFVMYPUCJG3PfhApBup6Zp4BSaqgc773jJgq/UI4=";
   };
 
   nativeBuildInputs = [
