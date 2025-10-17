From: "Hans Christian Schmitz" <git@hcsch.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fna3d: remove non-existent mainProgram meta
Date: Fri, 17 Oct 2025 14:52:47 +0000
Message-ID: <452952.patch.e04447612605@nixpkgs.nixlore.dev>
In-Reply-To: <452952@nixpkgs.nixlore.dev>
References: <452952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452952/commits/e04447612605ae07724c6cb72411638524b10aa1
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fna3d does not provide any installable binaries, except for those built
when tracing support is enabled (and it does not by default install
those). Tracing support and associated binaries could be added as an
optional feature, but currently require patching the CMakeLists.txt, or
manual installation steps.
---
 pkgs/by-name/fn/fna3d/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/fn/fna3d/package.nix b/pkgs/by-name/fn/fna3d/package.nix
index 6cb0c78a54f5..f93ce8c7d5a2 100644
--- a/pkgs/by-name/fn/fna3d/package.nix
+++ b/pkgs/by-name/fn/fna3d/package.nix
@@ -31,7 +31,6 @@ stdenv.mkDerivation rec {
     homepage = "https://fna-xna.github.io/";
     license = lib.licenses.mspl;
     platforms = lib.platforms.linux;
-    mainProgram = "fna3d";
     maintainers = with lib.maintainers; [ mrtnvgr ];
   };
 }
