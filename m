From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] girara: 0.4.5 -> 2026.02.04
Date: Sun, 08 Feb 2026 00:25:33 +0000
Message-ID: <488146.patch.567a87a79bc7@nixpkgs.nixlore.dev>
In-Reply-To: <488146@nixpkgs.nixlore.dev>
References: <488146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488146/commits/567a87a79bc79c81c966c63b3905cc72270a2b1e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/girara/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/girara/package.nix b/pkgs/by-name/gi/girara/package.nix
index 5a85ec08d7bb..adfe0ebf3f3e 100644
--- a/pkgs/by-name/gi/girara/package.nix
+++ b/pkgs/by-name/gi/girara/package.nix
@@ -19,7 +19,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "girara";
-  version = "0.4.5";
+  version = "2026.02.04";
 
   outputs = [
     "out"
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "pwmt";
     repo = "girara";
     tag = finalAttrs.version;
-    hash = "sha256-XjRmGgljlkvxwcbPmA9ZFAPAjbClSQDdmQU/GFeLLxI=";
+    hash = "sha256-wTVgldfo8pWdY244nNldiogioijv/k32w1A8pEqOTRE=";
   };
 
   nativeBuildInputs = [
