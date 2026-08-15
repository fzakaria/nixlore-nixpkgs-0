From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotip: 0.9.0 -> 0.10.1
Date: Sat, 15 Aug 2026 19:16:52 +0000
Message-ID: <553070.patch.26a097066464@nixpkgs.nixlore.dev>
In-Reply-To: <553070@nixpkgs.nixlore.dev>
References: <553070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553070/commits/26a097066464a9c33a0918d02c6c4c88c7dd27f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotip/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gotip/package.nix b/pkgs/by-name/go/gotip/package.nix
index e22811e695fa..8046f1097ea9 100644
--- a/pkgs/by-name/go/gotip/package.nix
+++ b/pkgs/by-name/go/gotip/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gotip";
-  version = "0.9.0";
+  version = "0.10.1";
 
   src = fetchFromGitHub {
     owner = "lusingander";
     repo = "gotip";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-W4N6O7cAUIFytjHIqbe7qSmuPHIpyhecw7bLyIP/LRU=";
+    hash = "sha256-jVZeyVujUnT0E43RNugdoGqrx8ybjNnzcHeP8y1tg8M=";
   };
 
-  vendorHash = "sha256-fQ/rx7gyBcQ3nE/eiCJgtjZCa50iZAuodIZjaRG/mjE=";
+  vendorHash = "sha256-YUBIL/TF3tnchxtkqMD4/+tPW+25EB6ujRsQaIRlaJo=";
 
   ldflags = [
     "-s"
