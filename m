From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] coqPackages.fcsl-pcm: modernize mkCoqDerivation release hash format
Date: Fri, 19 Sep 2025 09:02:31 +0000
Message-ID: <444273.patch.8e6115f91970@nixpkgs.nixlore.dev>
In-Reply-To: <444273@nixpkgs.nixlore.dev>
References: <444273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444273/commits/8e6115f919704e7b71dd4cf464f270bb059766c7
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/fcsl-pcm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/fcsl-pcm/default.nix b/pkgs/development/coq-modules/fcsl-pcm/default.nix
index 551957f4a294..38e2c7e1a0e0 100644
--- a/pkgs/development/coq-modules/fcsl-pcm/default.nix
+++ b/pkgs/development/coq-modules/fcsl-pcm/default.nix
@@ -29,7 +29,7 @@ mkCoqDerivation {
         (case (range "9.0" "9.1") (range "2.4.0" "2.5.0") "2.2.0")
       ]
       null;
-  release."2.2.0".sha256 = "sha256-VnfK+RHWiq27hxEJ9stpVp609/dMiPH6UHFhzaHdAnM=";
+  release."2.2.0".hash = "sha256-VnfK+RHWiq27hxEJ9stpVp609/dMiPH6UHFhzaHdAnM=";
   releaseRev = v: "v${v}";
 
   propagatedBuildInputs = [
