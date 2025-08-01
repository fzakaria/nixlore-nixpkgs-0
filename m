From: "nicoo" <nicoo@debian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/oci-containers: clean-up `dependsOn` example
Date: Fri, 01 Aug 2025 08:39:35 +0000
Message-ID: <430058.patch.19c9496c3ead@nixpkgs.nixlore.dev>
In-Reply-To: <430058@nixpkgs.nixlore.dev>
References: <430058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430058/commits/19c9496c3ead90c1986848f05dcb8d89962babd6
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is more compact, and removes a syntax error.
---
 nixos/modules/virtualisation/oci-containers.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
index 8641528e4f87..09c5a382c7d2 100644
--- a/nixos/modules/virtualisation/oci-containers.nix
+++ b/nixos/modules/virtualisation/oci-containers.nix
@@ -239,10 +239,8 @@ let
           example = literalExpression ''
             virtualisation.oci-containers.containers = {
               node1 = {};
-              node2 = {
-                dependsOn = [ "node1" ];
-              }
-            }
+              node2.dependsOn = [ "node1" ];
+            };
           '';
         };
 
