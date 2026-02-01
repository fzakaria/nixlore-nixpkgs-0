From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yubihsm-connector: add numinit as maintainer
Date: Sun, 01 Feb 2026 05:52:53 +0000
Message-ID: <485851.patch.d2af80bd8081@nixpkgs.nixlore.dev>
In-Reply-To: <485851@nixpkgs.nixlore.dev>
References: <485851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485851/commits/d2af80bd808191ce22be0a862ae670e084148c27
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
