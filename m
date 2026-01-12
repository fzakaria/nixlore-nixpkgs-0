From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] conmon: 2.1.13 -> 2.2.0
Date: Mon, 12 Jan 2026 20:48:55 +0000
Message-ID: <479481.patch.04a70f1d57fb@nixpkgs.nixlore.dev>
In-Reply-To: <479481@nixpkgs.nixlore.dev>
References: <479481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479481/commits/04a70f1d57fbeab44405a5c06e5bb842ee2ef196
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/conmon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/conmon/package.nix b/pkgs/by-name/co/conmon/package.nix
index ad0840384a40..0e4ec33d029a 100644
--- a/pkgs/by-name/co/conmon/package.nix
+++ b/pkgs/by-name/co/conmon/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "conmon";
-  version = "2.1.13";
+  version = "2.2.0";
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = "conmon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/Kt49c8a+R/+Z3KmFLpRTG+BdfPDAOEUtSis3alLAUQ=";
+    hash = "sha256-RVzjqTqw1NGAzXwiAKekByXA1aGgFrfwo3RtGKrfODk=";
     leaveDotGit = true;
     postFetch = ''
       cd $out
