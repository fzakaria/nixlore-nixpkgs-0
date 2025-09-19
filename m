From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] coqPackages.atbr: modernize mkCoqDerivation release hash format
Date: Fri, 19 Sep 2025 09:01:54 +0000
Message-ID: <444273.patch.bf203cad2a2b@nixpkgs.nixlore.dev>
In-Reply-To: <444273@nixpkgs.nixlore.dev>
References: <444273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444273/commits/bf203cad2a2bb6b3a7ffa43aad51819f56c1c09b
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/atbr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/atbr/default.nix b/pkgs/development/coq-modules/atbr/default.nix
index 3e5598b81dbb..2a1b3212494e 100644
--- a/pkgs/development/coq-modules/atbr/default.nix
+++ b/pkgs/development/coq-modules/atbr/default.nix
@@ -20,7 +20,7 @@ mkCoqDerivation {
       }
     ] null;
   release = {
-    "8.20.0".sha256 = "sha256-Okhtq6Gnq4HA3tEZJvf8JBnmk3OKdm6hC1qINmoShmo=";
+    "8.20.0".hash = "sha256-Okhtq6Gnq4HA3tEZJvf8JBnmk3OKdm6hC1qINmoShmo=";
   };
   releaseRev = v: "v${v}";
 
