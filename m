From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/52] reuse: switch to python3Packages set from python3.pkgs
Date: Mon, 27 Apr 2026 22:09:35 +0000
Message-ID: <514227.patch.e271946392b1@nixpkgs.nixlore.dev>
In-Reply-To: <514227@nixpkgs.nixlore.dev>
References: <514227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514227/commits/e271946392b1c2b67322ab649cf4f82481229df2
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 14486aa99b8a..6a4d0d823d1d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3232,7 +3232,7 @@ with pkgs;
     resholve
     ;
 
-  reuse = with python3.pkgs; toPythonApplication reuse;
+  reuse = with python3Packages; toPythonApplication reuse;
 
   rmate = rubyPackages.rmate;
 
