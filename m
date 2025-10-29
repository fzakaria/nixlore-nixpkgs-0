From: "Karpfen" <karpfen@karpfen.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mgmt: add karpfediem to maintainers list
Date: Wed, 29 Oct 2025 16:48:01 +0000
Message-ID: <456777.patch.d7446d5043f2@nixpkgs.nixlore.dev>
In-Reply-To: <456777@nixpkgs.nixlore.dev>
References: <456777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456777/commits/d7446d5043f258d21133cb60b70d06ed33b50a94
X-GitHub-Login: karpfediem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mg/mgmt/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mg/mgmt/package.nix b/pkgs/by-name/mg/mgmt/package.nix
index 2b2bacbd2a00..572676277fa0 100644
--- a/pkgs/by-name/mg/mgmt/package.nix
+++ b/pkgs/by-name/mg/mgmt/package.nix
@@ -52,11 +52,14 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "." ];
 
-  meta = with lib; {
+  meta = {
     description = "Next generation distributed, event-driven, parallel config management";
     homepage = "https://mgmtconfig.com";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ urandom ];
+    maintainers = with lib.maintainers; [
+      urandom
+      karpfediem
+    ];
     mainProgram = "mgmt";
   };
 })
