From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-credential-email: 5.9.1 -> 5.9.4
Date: Sun, 15 Mar 2026 14:07:03 +0000
Message-ID: <500081.patch.8077994f608b@nixpkgs.nixlore.dev>
In-Reply-To: <500081@nixpkgs.nixlore.dev>
References: <500081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500081/commits/8077994f608b2b3a5d984cbcac8f180eae668962
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-credential-email/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-credential-email/package.nix b/pkgs/by-name/gi/git-credential-email/package.nix
index 2a52fa750766..9b91418a7398 100644
--- a/pkgs/by-name/gi/git-credential-email/package.nix
+++ b/pkgs/by-name/gi/git-credential-email/package.nix
@@ -26,13 +26,13 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   inherit pname;
-  version = "5.9.1";
+  version = "5.9.4";
 
   src = fetchFromGitHub {
     owner = "AdityaGarg8";
     repo = "git-credential-email";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QcPsd9iAzxF04+GuHe4gVJoJPtSyj/nHQ/PpNYyc72w=";
+    hash = "sha256-HIWqhPhI9SM0lTzqUXpPC6V9+nVFWK/p04gp8zuIEVk=";
   };
 
   dependencies =
