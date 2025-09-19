From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] coqPackages.coq-tactical: modernize mkCoqDerivation release hash format
Date: Fri, 19 Sep 2025 09:02:16 +0000
Message-ID: <444273.patch.6a728a7eea47@nixpkgs.nixlore.dev>
In-Reply-To: <444273@nixpkgs.nixlore.dev>
References: <444273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444273/commits/6a728a7eea470fe65b075601fa66ff29eb5cef19
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/coq-tactical/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/coq-tactical/default.nix b/pkgs/development/coq-modules/coq-tactical/default.nix
index 55254fc86a3e..b06b666f8134 100644
--- a/pkgs/development/coq-modules/coq-tactical/default.nix
+++ b/pkgs/development/coq-modules/coq-tactical/default.nix
@@ -22,7 +22,7 @@ mkCoqDerivation {
 
   release."2022-02-15" = {
     rev = "7c26f9a017395c240845184dfed23489d29dbae5";
-    sha256 = "sha256-SNoQzGYw5tuabHUDwMAyUsAa/WNoYjmyR85b7a0hVl4=";
+    hash = "sha256-SNoQzGYw5tuabHUDwMAyUsAa/WNoYjmyR85b7a0hVl4=";
   };
 
   installPhase = ''
