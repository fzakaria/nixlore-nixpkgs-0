From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/36] rPackages.PKbioanalysis: fix build
Date: Fri, 13 Feb 2026 06:13:26 +0000
Message-ID: <490019.patch.c9f7982decb3@nixpkgs.nixlore.dev>
In-Reply-To: <490019@nixpkgs.nixlore.dev>
References: <490019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490019/commits/c9f7982decb373e349f867e8f5a29ac32c39f358
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 49e4c1f55d4d..2f95bebb45db 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1749,6 +1749,7 @@ let
     "teal_code"
     "TreeTools"
     "TreeSearch"
+    "PKbioanalysis"
     "ACNE"
     "APAlyzer"
     "BAT"
