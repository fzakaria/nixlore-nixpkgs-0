From: "Gaute Ravndal" <gaute.ravndal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] git-annex-remote-googledrive: remove gravndal from maintainers
Date: Wed, 08 Apr 2026 14:55:54 +0000
Message-ID: <507966.patch.a01485eeac9d@nixpkgs.nixlore.dev>
In-Reply-To: <507966@nixpkgs.nixlore.dev>
References: <507966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507966/commits/a01485eeac9d4c018d86d625ff3346c75606c091
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-annex-remote-googledrive/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-annex-remote-googledrive/package.nix b/pkgs/by-name/gi/git-annex-remote-googledrive/package.nix
index a37d77a8f7b8..beaa9c3edf43 100644
--- a/pkgs/by-name/gi/git-annex-remote-googledrive/package.nix
+++ b/pkgs/by-name/gi/git-annex-remote-googledrive/package.nix
@@ -37,7 +37,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     description = "Git-annex special remote for Google Drive";
     homepage = "https://github.com/Lykos153/git-annex-remote-googledrive";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ gravndal ];
+    maintainers = [ ];
     mainProgram = "git-annex-remote-googledrive";
   };
 })
