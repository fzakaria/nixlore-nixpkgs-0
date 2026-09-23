From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/tests/upnp: add liff as a maintainer
Date: Wed, 23 Sep 2026 14:48:46 +0000
Message-ID: <566225.patch.63607a5477c9@nixpkgs.nixlore.dev>
In-Reply-To: <566225@nixpkgs.nixlore.dev>
References: <566225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566225/commits/63607a5477c96dd19c5d82d657b39daf117792c6
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/upnp.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/upnp.nix b/nixos/tests/upnp.nix
index 1971943b267c..082f6c54ec59 100644
--- a/nixos/tests/upnp.nix
+++ b/nixos/tests/upnp.nix
@@ -17,7 +17,10 @@ import ./make-test-python.nix (
   {
     name = "upnp";
     meta = with pkgs.lib.maintainers; {
-      maintainers = [ bobvanderlinden ];
+      maintainers = [
+        bobvanderlinden
+        liff
+      ];
     };
 
     nodes = {
@@ -121,6 +124,5 @@ import ./make-test-python.nix (
         client1.wait_for_unit("httpd")
         client2.wait_until_succeeds("curl -f http://${externalRouterAddress}:9000/")
       '';
-
   }
 )
