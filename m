From: "TheRealGramdalf" <gramdalftech@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/networkmanager: fix dead links
Date: Wed, 28 Oct 2026 21:09:38 +0000
Message-ID: <580232.patch.694d2ee10805@nixpkgs.nixlore.dev>
In-Reply-To: <580232@nixpkgs.nixlore.dev>
References: <580232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580232/commits/694d2ee1080555dc9323eea365b431f8524b19e9
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

developer.gnome.org/NetworkManager redirects to networkmanager.dev, and does not redirect to the correct page. Updated all links and verified that the hash fragments still work.
---
 .../services/networking/networkmanager.nix     | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index 4a4eb003f22f..0808a79cf445 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -183,9 +183,7 @@ in
         description = ''
           Configuration for the [connection] section of NetworkManager.conf.
           Refer to
-          [
-            https://developer.gnome.org/NetworkManager/stable/NetworkManager.conf.html#id-1.2.3.11
-          ](https://developer.gnome.org/NetworkManager/stable/NetworkManager.conf.html)
+            <https://networkmanager.dev/docs/api/latest/NetworkManager.conf.html#id-1.2.3.11>
           or
           {manpage}`NetworkManager.conf(5)`
           for more information.
@@ -198,9 +196,7 @@ in
         description = ''
           Configuration added to the generated NetworkManager.conf, note that you can overwrite settings with this.
           Refer to
-          [
-            https://developer.gnome.org/NetworkManager/stable/NetworkManager.conf.html
-          ](https://developer.gnome.org/NetworkManager/stable/NetworkManager.conf.html)
+            <https://networkmanager.dev/docs/api/latest/NetworkManager.conf.html>
           or
           {manpage}`NetworkManager.conf(5)`
           for more information.
@@ -214,9 +210,7 @@ in
           List of interfaces that will not be managed by NetworkManager.
           Interface name can be specified here, but if you need more fidelity,
           refer to
-          [
-            https://developer.gnome.org/NetworkManager/stable/NetworkManager.conf.html#device-spec
-          ](https://developer.gnome.org/NetworkManager/stable/NetworkManager.conf.html#device-spec)
+            <https://networkmanager.dev/docs/api/latest/NetworkManager.conf.html#device-spec>
           or the "Device List Format" Appendix of
           {manpage}`NetworkManager.conf(5)`.
         '';
@@ -350,9 +344,7 @@ in
           Set the DNS ({file}`resolv.conf`) processing mode.
 
           A description of these modes can be found in the main section of
-          [
-            https://developer.gnome.org/NetworkManager/stable/NetworkManager.conf.html
-          ](https://developer.gnome.org/NetworkManager/stable/NetworkManager.conf.html)
+            <https://networkmanager.dev/docs/api/latest/NetworkManager.conf.html>
           or in
           {manpage}`NetworkManager.conf(5)`.
         '';
@@ -374,7 +366,7 @@ in
                 default = "basic";
                 description = ''
                   Dispatcher hook type. Look up the hooks described at
-                  [https://developer.gnome.org/NetworkManager/stable/NetworkManager.html](https://developer.gnome.org/NetworkManager/stable/NetworkManager.html)
+                    <https://networkmanager.dev/docs/api/latest/NetworkManager-dispatcher.html>
                   and choose the type depending on the output folder.
                   You should then filter the event type (e.g., "up"/"down") from within your script.
                 '';
