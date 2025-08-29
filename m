From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swaglyrics: unstable-2021-06-17 -> 1.2.2
Date: Fri, 29 Aug 2025 01:51:16 +0000
Message-ID: <438086.patch.7dfe1303ee61@nixpkgs.nixlore.dev>
In-Reply-To: <438086@nixpkgs.nixlore.dev>
References: <438086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438086/commits/7dfe1303ee6141673d19682a99981330b5f30790
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swaglyrics/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sw/swaglyrics/package.nix b/pkgs/by-name/sw/swaglyrics/package.nix
index 5c4e6031286b..2d7b68d4abd7 100644
--- a/pkgs/by-name/sw/swaglyrics/package.nix
+++ b/pkgs/by-name/sw/swaglyrics/package.nix
@@ -7,7 +7,7 @@
 
 python3.pkgs.buildPythonApplication {
   pname = "swaglyrics";
-  version = "unstable-2021-06-17";
+  version = "1.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
