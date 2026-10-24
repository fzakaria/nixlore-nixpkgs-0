From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] upterm: add debtquity as maintainer
Date: Sat, 24 Oct 2026 03:19:19 +0000
Message-ID: <578147.patch.ec2ac0df3bf1@nixpkgs.nixlore.dev>
In-Reply-To: <578147@nixpkgs.nixlore.dev>
References: <578147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578147/commits/ec2ac0df3bf1cc5a08eab14cc6b926c4248006bd
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* add self as maintainer
* add/update meta attributes
---
 pkgs/by-name/up/upterm/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/up/upterm/package.nix b/pkgs/by-name/up/upterm/package.nix
index 725194b9d30d..29da350230df 100644
--- a/pkgs/by-name/up/upterm/package.nix
+++ b/pkgs/by-name/up/upterm/package.nix
@@ -69,7 +69,12 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "Secure terminal-session sharing";
     homepage = "https://upterm.dev";
+    changelog = "https://github.com/owenthereal/upterm/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ hax404 ];
+    maintainers = with lib.maintainers; [
+      hax404
+      debtquity
+    ];
+    mainProgram = "upterm";
   };
 })
