From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] gyroflow: add BatteredBunny & Br1ght0ne as maintainer
Date: Sun, 02 Aug 2026 14:24:16 +0000
Message-ID: <548433.patch.4e1e29ce0fa4@nixpkgs.nixlore.dev>
In-Reply-To: <548433@nixpkgs.nixlore.dev>
References: <548433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548433/commits/4e1e29ce0fa4724b7cb4682f8b90e025640a37ef
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gy/gyroflow/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gy/gyroflow/package.nix b/pkgs/by-name/gy/gyroflow/package.nix
index 403daad8d680..9e506ff0b338 100644
--- a/pkgs/by-name/gy/gyroflow/package.nix
+++ b/pkgs/by-name/gy/gyroflow/package.nix
@@ -229,7 +229,10 @@ rustPlatform.buildRustPackage rec {
       gpl3Plus
       cc0
     ];
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      Br1ght0ne
+      BatteredBunny
+    ];
     platforms = [
       "aarch64-darwin"
       "x86_64-linux"
