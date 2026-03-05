From: "Pasha Fistanto" <fistanto@ibr.cs.tu-bs.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixosTests.syncthing-many-devices: Test a folder ID with white spaces
Date: Thu, 05 Mar 2026 13:09:56 +0000
Message-ID: <496885.patch.62e64cd2b669@nixpkgs.nixlore.dev>
In-Reply-To: <496885@nixpkgs.nixlore.dev>
References: <496885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496885/commits/62e64cd2b669a053f62fe58a7262ec74a0d5ebf2
X-GitHub-Login: s1syph0s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/syncthing/many-devices.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/syncthing/many-devices.nix b/nixos/tests/syncthing/many-devices.nix
index 520d11df0502..a07977e65a4f 100644
--- a/nixos/tests/syncthing/many-devices.nix
+++ b/nixos/tests/syncthing/many-devices.nix
@@ -126,6 +126,10 @@ let
       t = "folder";
       id = "DeleteMe";
     }
+    {
+      t = "folder";
+      id = "Delete Me";
+    }
   ];
   addDeviceToDeleteScript = pkgs.writers.writeBash "syncthing-add-device-to-delete.sh" ''
     set -euo pipefail
