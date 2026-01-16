From: "mana-byte" <manaikilaut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.mistralai: add mana-byte to maintainers
Date: Fri, 16 Jan 2026 23:54:08 +0000
Message-ID: <480854.patch.e4634e0583ca@nixpkgs.nixlore.dev>
In-Reply-To: <480854@nixpkgs.nixlore.dev>
References: <480854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480854/commits/e4634e0583caa28d161de4e9af6aa7c84a97d530
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mistralai/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mistralai/default.nix b/pkgs/development/python-modules/mistralai/default.nix
index d6def4e2bc9c..dbbc358e16a9 100644
--- a/pkgs/development/python-modules/mistralai/default.nix
+++ b/pkgs/development/python-modules/mistralai/default.nix
@@ -91,6 +91,9 @@ buildPythonPackage rec {
     homepage = "https://github.com/mistralai/client-python";
     changelog = "https://github.com/mistralai/client-python/blob/${src.tag}/RELEASES.md";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ GaetanLepage ];
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+      mana-byte
+    ];
   };
 }
