From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/52] gruut-ipa: switch to python3Packages set from python3.pkgs
Date: Mon, 27 Apr 2026 22:09:30 +0000
Message-ID: <514227.patch.30285ac56a1c@nixpkgs.nixlore.dev>
In-Reply-To: <514227@nixpkgs.nixlore.dev>
References: <514227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514227/commits/30285ac56a1ccf0195cc8bd198614794a51064d9
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e3ac37a2192b..46ae0ede4a0d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2455,7 +2455,7 @@ with pkgs;
 
   gruut = with python3Packages; toPythonApplication gruut;
 
-  gruut-ipa = with python3.pkgs; toPythonApplication gruut-ipa;
+  gruut-ipa = with python3Packages; toPythonApplication gruut-ipa;
 
   gup = callPackage ../development/tools/build-managers/gup { };
 
