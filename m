From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] coqPackages.bbv: modernize mkCoqDerivation release hash format
Date: Fri, 19 Sep 2025 09:01:57 +0000
Message-ID: <444273.patch.24bd08564f1d@nixpkgs.nixlore.dev>
In-Reply-To: <444273@nixpkgs.nixlore.dev>
References: <444273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444273/commits/24bd08564f1d06d0d3ea75f78e8a48826c32eb8c
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/bbv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/bbv/default.nix b/pkgs/development/coq-modules/bbv/default.nix
index d0b19271f28f..a2988761d213 100644
--- a/pkgs/development/coq-modules/bbv/default.nix
+++ b/pkgs/development/coq-modules/bbv/default.nix
@@ -21,7 +21,7 @@ mkCoqDerivation {
       }
     ] null;
   release = {
-    "1.5".sha256 = "sha256-8/VPsfhNpuYpLmLC/hWszDhgvS6n8m7BRxUlea8PSUw=";
+    "1.5".hash = "sha256-8/VPsfhNpuYpLmLC/hWszDhgvS6n8m7BRxUlea8PSUw=";
   };
   releaseRev = v: "v${v}";
 
