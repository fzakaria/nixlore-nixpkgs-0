From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/23] nixos/tests/envfs: Explicit systemdStage1 arg
Date: Fri, 22 Aug 2025 05:45:28 +0000
Message-ID: <435781.patch.58dc3d61dc02@nixpkgs.nixlore.dev>
In-Reply-To: <435781@nixpkgs.nixlore.dev>
References: <435781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435781/commits/58dc3d61dc022b93e548614103e0b37fed9b51b6
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/envfs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/envfs.nix b/nixos/tests/envfs.nix
index 78946285ed68..a209b2c8db2c 100644
--- a/nixos/tests/envfs.nix
+++ b/nixos/tests/envfs.nix
@@ -1,6 +1,6 @@
 {
   pkgs,
-  systemdStage1 ? false,
+  systemdStage1,
   ...
 }:
 
