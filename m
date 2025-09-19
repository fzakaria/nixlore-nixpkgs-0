From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] coqPackages.coinduction: modernize mkCoqDerivation release hash format
Date: Fri, 19 Sep 2025 09:02:05 +0000
Message-ID: <444273.patch.80cc0d0eb744@nixpkgs.nixlore.dev>
In-Reply-To: <444273@nixpkgs.nixlore.dev>
References: <444273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444273/commits/80cc0d0eb744902cec080dedbdff2bc6f6b74448
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/coinduction/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/coinduction/default.nix b/pkgs/development/coq-modules/coinduction/default.nix
index 2b6f52e7ae91..40f81095f00d 100644
--- a/pkgs/development/coq-modules/coinduction/default.nix
+++ b/pkgs/development/coq-modules/coinduction/default.nix
@@ -21,7 +21,7 @@ mkCoqDerivation {
       }
     ] null;
   release = {
-    "1.9".sha256 = "sha256-bBU+xDklnzJBeN41GarW5KXzD8eKsOYtb//ULYumwWE=";
+    "1.9".hash = "sha256-bBU+xDklnzJBeN41GarW5KXzD8eKsOYtb//ULYumwWE=";
   };
   releaseRev = v: "v${v}";
 
