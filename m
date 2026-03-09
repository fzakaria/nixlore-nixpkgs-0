From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] yubihsm-connector: add numinit as maintainer
Date: Mon, 09 Mar 2026 08:18:20 +0000
Message-ID: <498163.patch.109746f06863@nixpkgs.nixlore.dev>
In-Reply-To: <498163@nixpkgs.nixlore.dev>
References: <498163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498163/commits/109746f06863eb6b03292ecc9d1ae7936886683c
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d2af80bd808191ce22be0a862ae670e084148c27)
---
 pkgs/by-name/yu/yubihsm-connector/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/yu/yubihsm-connector/package.nix b/pkgs/by-name/yu/yubihsm-connector/package.nix
index e70c42a4ba5c..751e37287642 100644
--- a/pkgs/by-name/yu/yubihsm-connector/package.nix
+++ b/pkgs/by-name/yu/yubihsm-connector/package.nix
@@ -49,7 +49,10 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "Performs the communication between the YubiHSM 2 and applications that use it";
     homepage = "https://developers.yubico.com/yubihsm-connector/";
-    maintainers = with lib.maintainers; [ matthewcroughan ];
+    maintainers = with lib.maintainers; [
+      matthewcroughan
+      numinit
+    ];
     license = lib.licenses.asl20;
     mainProgram = "yubihsm-connector";
   };
