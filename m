From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/tests/opensnitch: adopt
Date: Wed, 03 Jun 2026 18:59:12 +0000
Message-ID: <527693.patch.f0d605d58830@nixpkgs.nixlore.dev>
In-Reply-To: <527693@nixpkgs.nixlore.dev>
References: <527693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527693/commits/f0d605d58830dc9f2887580c007e9a00453f3cfe
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/opensnitch.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/opensnitch.nix b/nixos/tests/opensnitch.nix
index cde4ae6efc17..2694e0f9b641 100644
--- a/nixos/tests/opensnitch.nix
+++ b/nixos/tests/opensnitch.nix
@@ -11,7 +11,10 @@ in
   name = "opensnitch";
 
   meta = with pkgs.lib.maintainers; {
-    maintainers = [ onny ];
+    maintainers = [
+      onny
+      grimmauld
+    ];
   };
 
   nodes = {
