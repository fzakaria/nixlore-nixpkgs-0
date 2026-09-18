From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unpoller: 5.2.4 -> 5.2.6
Date: Fri, 18 Sep 2026 02:08:24 +0000
Message-ID: <564406.patch.1de12e780638@nixpkgs.nixlore.dev>
In-Reply-To: <564406@nixpkgs.nixlore.dev>
References: <564406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564406/commits/1de12e780638d2781303460058b459c6c0a031f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unpoller/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/unpoller/package.nix b/pkgs/by-name/un/unpoller/package.nix
index 9a431a3537f2..1400c1fbf614 100644
--- a/pkgs/by-name/un/unpoller/package.nix
+++ b/pkgs/by-name/un/unpoller/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "unpoller";
-  version = "5.2.4";
+  version = "5.2.6";
 
   src = fetchFromGitHub {
     owner = "unpoller";
     repo = "unpoller";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-+WkvpyZzsM6sKnI2E/DxP4dqYtCn0ujYaL3f5iO6xOU=";
+    hash = "sha256-K7V+YT97r+Rgya/eBcJl7phgPyZYJIltxuxiFYDtCkM=";
   };
 
-  vendorHash = "sha256-RDvg9oJFIzUU4G6K6E2o14l403KL5a8EBHQQRyQd3DE=";
+  vendorHash = "sha256-3geIlYnuolVpYbCuWH6/22nMCHNNBZMMw0DDlTj8vNA=";
 
   ldflags = [
     "-w"
