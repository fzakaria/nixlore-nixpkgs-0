From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pipewire: fix nix formatting
Date: Wed, 05 Aug 2026 19:48:22 +0000
Message-ID: <549648.patch.12f595996330@nixpkgs.nixlore.dev>
In-Reply-To: <549648@nixpkgs.nixlore.dev>
References: <549648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549648/commits/12f59599633080197fa5b1e901e1c3bcf154b585
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/desktops/pipewire/pipewire.nix   | 43 ++++++++++---------
 1 file changed, 22 insertions(+), 21 deletions(-)

diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
index 8d4b0a608d0d..91d834ceb2c5 100644
--- a/nixos/modules/services/desktops/pipewire/pipewire.nix
+++ b/nixos/modules/services/desktops/pipewire/pipewire.nix
@@ -286,27 +286,28 @@ in
         default = [ ];
         example = literalExpression ''
           [
-                    (pkgs.writeTextDir "share/pipewire/pipewire.conf.d/10-loopback.conf" '''
-                      context.modules = [
-                      {   name = libpipewire-module-loopback
-                          args = {
-                            node.description = "Scarlett Focusrite Line 1"
-                            capture.props = {
-                                audio.position = [ FL ]
-                                stream.dont-remix = true
-                                node.target = "alsa_input.usb-Focusrite_Scarlett_Solo_USB_Y7ZD17C24495BC-00.analog-stereo"
-                                node.passive = true
-                            }
-                            playback.props = {
-                                node.name = "SF_mono_in_1"
-                                media.class = "Audio/Source"
-                                audio.position = [ MONO ]
-                            }
-                          }
-                      }
-                      ]
-                    ''')
-                  ]'';
+            (pkgs.writeTextDir "share/pipewire/pipewire.conf.d/10-loopback.conf" '''
+              context.modules = [
+              {   name = libpipewire-module-loopback
+                  args = {
+                    node.description = "Scarlett Focusrite Line 1"
+                    capture.props = {
+                        audio.position = [ FL ]
+                        stream.dont-remix = true
+                        node.target = "alsa_input.usb-Focusrite_Scarlett_Solo_USB_Y7ZD17C24495BC-00.analog-stereo"
+                        node.passive = true
+                    }
+                    playback.props = {
+                        node.name = "SF_mono_in_1"
+                        media.class = "Audio/Source"
+                        audio.position = [ MONO ]
+                    }
+                  }
+              }
+              ]
+            ''')
+          ]
+        '';
         description = ''
           List of packages that provide PipeWire configuration, in the form of
           `share/pipewire/*/*.conf` files.
