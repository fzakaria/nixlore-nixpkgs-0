From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-credential-outlook: 5.5.2 -> 5.5.3
Date: Wed, 10 Dec 2025 14:14:11 +0000
Message-ID: <469608.patch.1905285979d4@nixpkgs.nixlore.dev>
In-Reply-To: <469608@nixpkgs.nixlore.dev>
References: <469608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469608/commits/1905285979d4226faed10203a07d4b36188d9038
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
