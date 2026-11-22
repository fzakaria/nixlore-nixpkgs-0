From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/30] wealthfolio-server: use --subpackage in updateScript
Date: Sun, 22 Nov 2026 23:05:58 +0000
Message-ID: <591897.patch.f85fc106ef22@nixpkgs.nixlore.dev>
In-Reply-To: <591897@nixpkgs.nixlore.dev>
References: <591897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591897/commits/f85fc106ef2225e34bfb26fa4b629d49957dda9b
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/we/wealthfolio-server/update.sh | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/we/wealthfolio-server/update.sh b/pkgs/by-name/we/wealthfolio-server/update.sh
index c3916f8f8012..c852522463c0 100755
--- a/pkgs/by-name/we/wealthfolio-server/update.sh
+++ b/pkgs/by-name/we/wealthfolio-server/update.sh
@@ -2,5 +2,4 @@
 #!nix-shell -i bash
 #!nix-shell -p nix-update
 
-nix-update wealthfolio-server
-nix-update --version=skip wealthfolio-server.frontend
+nix-update wealthfolio-server --subpackage frontend
