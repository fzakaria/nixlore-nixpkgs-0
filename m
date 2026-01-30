From: "sweenu" <contact@sweenu.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/n8n: add maintainers
Date: Fri, 30 Jan 2026 10:32:48 +0000
Message-ID: <485285.patch.38774ce052bd@nixpkgs.nixlore.dev>
In-Reply-To: <485285@nixpkgs.nixlore.dev>
References: <485285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485285/commits/38774ce052bdd853ff28006ba79d10536a18f365
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/n8n.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/misc/n8n.nix b/nixos/modules/services/misc/n8n.nix
index edb387fa8bca..8fdd4ccba0e1 100644
--- a/nixos/modules/services/misc/n8n.nix
+++ b/nixos/modules/services/misc/n8n.nix
@@ -32,6 +32,11 @@ let
   );
 in
 {
+  meta.maintainers = with lib.maintainers; [
+    sweenu
+    gepbird
+  ];
+
   imports = [
     (lib.mkRemovedOptionModule [ "services" "n8n" "settings" ] "Use services.n8n.environment instead.")
     (lib.mkRemovedOptionModule [
