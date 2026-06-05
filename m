From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.aqualogic: add meta.changelog
Date: Fri, 05 Jun 2026 02:50:14 +0000
Message-ID: <528196.patch.c42c8c025bd4@nixpkgs.nixlore.dev>
In-Reply-To: <528196@nixpkgs.nixlore.dev>
References: <528196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528196/commits/c42c8c025bd443428ac7fb6863aef956c7f65c39
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aqualogic/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/aqualogic/default.nix b/pkgs/development/python-modules/aqualogic/default.nix
index 7c3f7840cd94..e8bcded1f399 100644
--- a/pkgs/development/python-modules/aqualogic/default.nix
+++ b/pkgs/development/python-modules/aqualogic/default.nix
@@ -40,6 +40,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Python library to interface with Hayward/Goldline AquaLogic/ProLogic pool controllers";
     homepage = "https://github.com/swilson/aqualogic";
+    changelog = "https://github.com/swilson/aqualogic/releases/tag/${finalAttrs.version}";
     license = with lib.licenses; [ mit ];
     maintainers = with lib.maintainers; [ fab ];
   };
