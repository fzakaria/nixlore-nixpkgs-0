From: "C4 Patino" <c4patino@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fsuae: maintainers add c4patino
Date: Sun, 07 Sep 2025 16:56:22 +0000
Message-ID: <440991.patch.5bd18455d498@nixpkgs.nixlore.dev>
In-Reply-To: <440991@nixpkgs.nixlore.dev>
References: <440991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440991/commits/5bd18455d498055716c2dc832919663a33384335
X-GitHub-Login: c4patino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fs/fsuae/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fs/fsuae/package.nix b/pkgs/by-name/fs/fsuae/package.nix
index bffc46e4dab3..714520534d48 100644
--- a/pkgs/by-name/fs/fsuae/package.nix
+++ b/pkgs/by-name/fs/fsuae/package.nix
@@ -69,7 +69,9 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = lib.licenses.gpl2Plus;
     mainProgram = "fs-uae";
-    maintainers = with lib.maintainers; [ ];
+    maintainers = with lib.maintainers; [
+      c4patino
+    ];
     platforms = with lib.systems.inspect; patternLogicalAnd patterns.isx86 patterns.isLinux;
   };
 })
