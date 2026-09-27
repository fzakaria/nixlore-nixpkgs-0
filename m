From: "Yiheng He" <yiheng.he@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/isolate: add hey2022 as maintainer
Date: Sun, 27 Sep 2026 00:09:23 +0000
Message-ID: <567288.patch.2c89be6c3d96@nixpkgs.nixlore.dev>
In-Reply-To: <567288@nixpkgs.nixlore.dev>
References: <567288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567288/commits/2c89be6c3d96de0cd3e4f551d32c7d45ee73ada6
X-GitHub-Login: hey2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/isolate.nix | 5 ++++-
 nixos/tests/isolate.nix            | 5 ++++-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/security/isolate.nix b/nixos/modules/security/isolate.nix
index 365b177bc7ab..39b8c3d1a792 100644
--- a/nixos/modules/security/isolate.nix
+++ b/nixos/modules/security/isolate.nix
@@ -154,5 +154,8 @@ in
     };
   };
 
-  meta.maintainers = with maintainers; [ virchau13 ];
+  meta.maintainers = with maintainers; [
+    virchau13
+    hey2022
+  ];
 }
diff --git a/nixos/tests/isolate.nix b/nixos/tests/isolate.nix
index 199275309beb..a49f5e1eab68 100644
--- a/nixos/tests/isolate.nix
+++ b/nixos/tests/isolate.nix
@@ -1,7 +1,10 @@
 { lib, ... }:
 {
   name = "isolate";
-  meta.maintainers = with lib.maintainers; [ virchau13 ];
+  meta.maintainers = with lib.maintainers; [
+    virchau13
+    hey2022
+  ];
 
   nodes = {
     machine = {
