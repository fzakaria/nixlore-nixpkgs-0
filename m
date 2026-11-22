From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/30] pomerium: use --subpackage in updateScript
Date: Sun, 22 Nov 2026 23:05:46 +0000
Message-ID: <591897.patch.e5fd07e630d4@nixpkgs.nixlore.dev>
In-Reply-To: <591897@nixpkgs.nixlore.dev>
References: <591897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591897/commits/e5fd07e630d43adb4f0f867a5617b2a09b7cff4c
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/po/pomerium/updater.sh | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/pomerium/updater.sh b/pkgs/by-name/po/pomerium/updater.sh
index 4ba7ef103a74..8804a90de785 100755
--- a/pkgs/by-name/po/pomerium/updater.sh
+++ b/pkgs/by-name/po/pomerium/updater.sh
@@ -15,5 +15,4 @@ if [[ "$UPDATE_NIX_OLD_VERSION" == "$version" ]]; then
 fi
 
 popd
-nix-update pomerium --version $version
-nix-update pomerium --version=skip --subpackage ui
+nix-update pomerium --version $version --subpackage ui
