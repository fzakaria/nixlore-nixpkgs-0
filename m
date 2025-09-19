From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] coqPackages.CakeMLExtraction: modernize mkCoqDerivation release hash format
Date: Fri, 19 Sep 2025 09:01:59 +0000
Message-ID: <444273.patch.f652c7f1fb44@nixpkgs.nixlore.dev>
In-Reply-To: <444273@nixpkgs.nixlore.dev>
References: <444273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444273/commits/f652c7f1fb441157f77760d18997664a5dda71ca
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/CakeMLExtraction/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/CakeMLExtraction/default.nix b/pkgs/development/coq-modules/CakeMLExtraction/default.nix
index 320af5310043..8ae631939b90 100644
--- a/pkgs/development/coq-modules/CakeMLExtraction/default.nix
+++ b/pkgs/development/coq-modules/CakeMLExtraction/default.nix
@@ -36,7 +36,7 @@
       ]
       null;
   release = {
-    "0.1.0".sha256 = "sha256-diDUTj0l4vliov9+Lg8lNRdkLE7JAfJn8OU7J/HgmDE=";
+    "0.1.0".hash = "sha256-diDUTj0l4vliov9+Lg8lNRdkLE7JAfJn8OU7J/HgmDE=";
   };
   releaseRev = v: "v${v}";
 
