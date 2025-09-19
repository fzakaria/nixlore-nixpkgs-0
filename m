From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] coqPackages.coqfmt: modernize mkCoqDerivation release hash format
Date: Fri, 19 Sep 2025 09:02:18 +0000
Message-ID: <444273.patch.4541dd71edc6@nixpkgs.nixlore.dev>
In-Reply-To: <444273@nixpkgs.nixlore.dev>
References: <444273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444273/commits/4541dd71edc60ac91bc0e4f55dfebb38e8bac8be
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/coqfmt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/coqfmt/default.nix b/pkgs/development/coq-modules/coqfmt/default.nix
index aa099ffce34e..a98d6e8fa6bc 100644
--- a/pkgs/development/coq-modules/coqfmt/default.nix
+++ b/pkgs/development/coq-modules/coqfmt/default.nix
@@ -17,7 +17,7 @@ mkCoqDerivation rec {
 
   release."master" = {
     rev = "c26ce64d6ad1a1c3cafee38ab4889ad3b68a5c33";
-    sha256 = "sha256-4Q0z/KUHrJZKeKJDqa9mkxfy9LrGh2xPt561muUFYAY=";
+    hash = "sha256-4Q0z/KUHrJZKeKJDqa9mkxfy9LrGh2xPt561muUFYAY=";
   };
   namePrefix = [ ];
 
