From: "Edgar Pireyn" <edgar@pireyn.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/frp: add self to maintainers
Date: Mon, 06 Apr 2026 16:34:11 +0000
Message-ID: <507312.patch.693faedb738c@nixpkgs.nixlore.dev>
In-Reply-To: <507312@nixpkgs.nixlore.dev>
References: <507312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507312/commits/693faedb738c66c6e3ab610097f47cadf47543a4
X-GitHub-Login: epireyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/frp.nix | 5 ++++-
 nixos/tests/frp.nix                       | 5 ++++-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/frp.nix b/nixos/modules/services/networking/frp.nix
index 0cb5b00fd350..fa636bbe06fc 100644
--- a/nixos/modules/services/networking/frp.nix
+++ b/nixos/modules/services/networking/frp.nix
@@ -175,5 +175,8 @@ in
     ) enabledInstances;
   };
 
-  meta.maintainers = with lib.maintainers; [ zaldnoay ];
+  meta.maintainers = with lib.maintainers; [
+    zaldnoay
+    epireyn
+  ];
 }
diff --git a/nixos/tests/frp.nix b/nixos/tests/frp.nix
index 1d71767f33d5..00982a6e05bf 100644
--- a/nixos/tests/frp.nix
+++ b/nixos/tests/frp.nix
@@ -13,7 +13,10 @@ let
 in
 {
   name = "frp";
-  meta.maintainers = with lib.maintainers; [ zaldnoay ];
+  meta.maintainers = with lib.maintainers; [
+    zaldnoay
+    epireyn
+  ];
   nodes = {
     frps = {
       networking = {
