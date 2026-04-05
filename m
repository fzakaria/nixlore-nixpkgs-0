From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] boulder: add miniharinn as a maintainer
Date: Sun, 05 Apr 2026 13:30:02 +0000
Message-ID: <506950.patch.98ee748981ad@nixpkgs.nixlore.dev>
In-Reply-To: <506950@nixpkgs.nixlore.dev>
References: <506950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506950/commits/98ee748981ad6527a67e6cbc541b10088f5ceca1
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boulder/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bo/boulder/package.nix b/pkgs/by-name/bo/boulder/package.nix
index f51c83dc40d5..1a26b442a091 100644
--- a/pkgs/by-name/bo/boulder/package.nix
+++ b/pkgs/by-name/bo/boulder/package.nix
@@ -358,6 +358,6 @@ buildGoModule (finalAttrs: {
     '';
     license = lib.licenses.mpl20;
     mainProgram = "boulder";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ miniharinn ];
   };
 })
