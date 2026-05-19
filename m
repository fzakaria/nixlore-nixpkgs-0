From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] cataclysm-dda: fix desktop file name in wrapper
Date: Tue, 19 May 2026 22:38:10 +0000
Message-ID: <522092.patch.d04dfa761776@nixpkgs.nixlore.dev>
In-Reply-To: <522092@nixpkgs.nixlore.dev>
References: <522092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522092/commits/d04dfa7617766bdd55493ab6795c7548c83504ea
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/cataclysm-dda/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/cataclysm-dda/wrapper.nix b/pkgs/games/cataclysm-dda/wrapper.nix
index 58d09b132686..8d377e7fe080 100644
--- a/pkgs/games/cataclysm-dda/wrapper.nix
+++ b/pkgs/games/cataclysm-dda/wrapper.nix
@@ -39,7 +39,7 @@ else
           mv "''${1}.bk" "$1"
           sed -i "$1" -e "s,${builtins.storeDir}/.\+\(/bin/cataclysm-tiles\),$out\1,"
       }
-      for script in "$out/share/applications/cataclysm-dda.desktop" \
+      for script in "$out/share/applications/org.cataclysmdda.CataclysmDDA.desktop" \
                     "$out/Applications/Cataclysm.app/Contents/MacOS/Cataclysm.sh"
       do
           if [ -e "$script" ]; then
