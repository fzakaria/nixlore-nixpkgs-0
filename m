From: "makerio" <78005038+makerio90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added new options
Date: Mon, 25 May 2026 23:43:34 +0000
Message-ID: <524243.patch.a30509fd5431@nixpkgs.nixlore.dev>
In-Reply-To: <524243@nixpkgs.nixlore.dev>
References: <524243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524243/commits/a30509fd54315ad2fb9c11450a0503c5fc091105
X-GitHub-Login: makerio90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/iptsd.nix | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/nixos/modules/services/hardware/iptsd.nix b/nixos/modules/services/hardware/iptsd.nix
index cecf88ec33d8..019cc13df9d0 100644
--- a/nixos/modules/services/hardware/iptsd.nix
+++ b/nixos/modules/services/hardware/iptsd.nix
@@ -43,6 +43,29 @@ in
               type = lib.types.bool;
             };
           };
+          Contacts = {
+            SizeMin = lib.mkOption {
+              default = false;
+              description = "The minimal diameter a contact must have.";
+              type = lib.types.float;
+            };
+            SizeMax = lib.mkOption {
+              default = false;
+              description = "The maximal diameter a contact can have.";
+              type = lib.types.float;
+            };
+            AspectMin = lib.mkOption {
+              default = false;
+              description = "The minimal aspect ratio a contact must have.";
+              type = lib.types.float;
+            };
+            AspectMax = lib.mkOption {
+              default = false;
+              description = "The maximal aspect ratio a contact can have.";
+              type = lib.types.float;
+            };
+            
+          };
         };
       };
     };
