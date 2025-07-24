From: "Adam J. Butler" <85082674+adam248@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] Add adam248 as maintainer
Date: Thu, 24 Jul 2025 04:00:36 +0000
Message-ID: <427952.patch.ae9e4919d3d4@nixpkgs.nixlore.dev>
In-Reply-To: <427952@nixpkgs.nixlore.dev>
References: <427952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427952/commits/ae9e4919d3d41a8db90abf7a07fd4f43572a0181
X-GitHub-Login: adam248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/automatic-ripping-machine/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/automatic-ripping-machine/package.nix b/pkgs/by-name/au/automatic-ripping-machine/package.nix
index e02eff44bc15..9e4f0b3b41ec 100644
--- a/pkgs/by-name/au/automatic-ripping-machine/package.nix
+++ b/pkgs/by-name/au/automatic-ripping-machine/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Automatic Ripping Machine – scripts for ripping and encoding optical discs";
     homepage    = "https://github.com/automatic-ripping-machine/automatic-ripping-machine";
     license     = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ];  # (Add yourself or appropriate maintainer here)
+    maintainers = with lib.maintainers; [ adam248 ];
     platforms   = lib.platforms.linux;
   };
 })
