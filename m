From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sope: 5.12.12 -> 5.12.14
Date: Tue, 01 Dec 2026 19:02:31 +0000
Message-ID: <596221.patch.86d087b2be70@nixpkgs.nixlore.dev>
In-Reply-To: <596221@nixpkgs.nixlore.dev>
References: <596221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596221/commits/86d087b2be702977803c70c5234bd70a4acdea04
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sope/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/sope/package.nix b/pkgs/by-name/so/sope/package.nix
index fb3c4832461b..dc1f0de15f75 100644
--- a/pkgs/by-name/so/sope/package.nix
+++ b/pkgs/by-name/so/sope/package.nix
@@ -14,13 +14,13 @@
 
 clangStdenv.mkDerivation rec {
   pname = "sope";
-  version = "5.12.12";
+  version = "5.12.14";
 
   src = fetchFromGitHub {
     owner = "Alinto";
     repo = "sope";
     rev = "SOPE-${version}";
-    hash = "sha256-DnWUss4nWvgNshL0dQcfUvDriJSEhz6GY/l4nu6xgDM=";
+    hash = "sha256-vvjvnSQSwnmD1K/YQmBU5jZr0OmBUNqCzhPRRZmZ4qo=";
   };
 
   postPatch = ''
