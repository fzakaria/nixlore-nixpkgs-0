From: =?utf-8?q?C=C3=A9dric_Barreteau?= <cbarrete@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buck2: reformat update command for easy copy-paste
Date: Sat, 06 Dec 2025 04:42:21 +0000
Message-ID: <468323.patch.d94d4c0ad866@nixpkgs.nixlore.dev>
In-Reply-To: <468323@nixpkgs.nixlore.dev>
References: <468323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468323/commits/d94d4c0ad86675e3ccec900c6a64c79ce9046750
X-GitHub-Login: cbarrete
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buck2/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/bu/buck2/package.nix b/pkgs/by-name/bu/buck2/package.nix
index 5220019a57bb..18eb89e75acc 100644
--- a/pkgs/by-name/bu/buck2/package.nix
+++ b/pkgs/by-name/bu/buck2/package.nix
@@ -33,9 +33,7 @@
 #
 # from the root of the nixpkgs git repository, run:
 #
-#    nix-shell maintainers/scripts/update.nix \
-#      --argstr commit true \
-#      --argstr package buck2
+#    nix-shell maintainers/scripts/update.nix --argstr commit true --argstr package buck2
 
 let
 
