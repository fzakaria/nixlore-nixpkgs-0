From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nixos/tests/keycloak: add anish to maintainers
Date: Wed, 18 Mar 2026 20:54:54 +0000
Message-ID: <501144.patch.99fb5cf5eef1@nixpkgs.nixlore.dev>
In-Reply-To: <501144@nixpkgs.nixlore.dev>
References: <501144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501144/commits/99fb5cf5eef1fba0d54b770e02ced3ec43abc033
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 nixos/tests/keycloak.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/keycloak.nix b/nixos/tests/keycloak.nix
index 01fc0e46e11c..741a0963d41e 100644
--- a/nixos/tests/keycloak.nix
+++ b/nixos/tests/keycloak.nix
@@ -25,7 +25,10 @@ let
       {
         name = "keycloak";
         meta = with pkgs.lib.maintainers; {
-          maintainers = [ talyz ];
+          maintainers = [
+            talyz
+            anish
+          ];
         };
 
         nodes = {
