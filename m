From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-credential-yahoo: 5.5.2 -> 5.5.3
Date: Wed, 10 Dec 2025 14:23:21 +0000
Message-ID: <469610.patch.75781627a63e@nixpkgs.nixlore.dev>
In-Reply-To: <469610@nixpkgs.nixlore.dev>
References: <469610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469610/commits/75781627a63e681fab0b51d2b04a1e86717d19dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-credential-email/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-credential-email/package.nix b/pkgs/by-name/gi/git-credential-email/package.nix
index 0e853cd058d0..bb0d86a24b44 100644
--- a/pkgs/by-name/gi/git-credential-email/package.nix
+++ b/pkgs/by-name/gi/git-credential-email/package.nix
@@ -26,13 +26,13 @@ let
 in
 python3Packages.buildPythonApplication rec {
   inherit pname;
-  version = "5.5.2";
+  version = "5.5.3";
 
   src = fetchFromGitHub {
     owner = "AdityaGarg8";
     repo = "git-credential-email";
     tag = "v${version}";
-    hash = "sha256-N4w339MvIOronA4MKS4ipLpQt+0xo+JVbgKWFYP2zP0=";
+    hash = "sha256-wMXU0KMzeuiZMwS8zQ8cbua0CHmbyIdzcpiEEB8WtuY=";
   };
 
   dependencies =
