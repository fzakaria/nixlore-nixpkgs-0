From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-credential-outlook: 5.9.1 -> 5.9.5
Date: Sun, 15 Mar 2026 14:01:51 +0000
Message-ID: <500077.patch.44781429d404@nixpkgs.nixlore.dev>
In-Reply-To: <500077@nixpkgs.nixlore.dev>
References: <500077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500077/commits/44781429d4048800b139f83ffb8d970669cb404f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-credential-email/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-credential-email/package.nix b/pkgs/by-name/gi/git-credential-email/package.nix
index 2a52fa750766..bb1320e435b1 100644
--- a/pkgs/by-name/gi/git-credential-email/package.nix
+++ b/pkgs/by-name/gi/git-credential-email/package.nix
@@ -26,13 +26,13 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   inherit pname;
-  version = "5.9.1";
+  version = "5.9.5";
 
   src = fetchFromGitHub {
     owner = "AdityaGarg8";
     repo = "git-credential-email";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QcPsd9iAzxF04+GuHe4gVJoJPtSyj/nHQ/PpNYyc72w=";
+    hash = "sha256-g98Lrg7dn3Z101Yn4WEKoObdg8UN01s3OUyHhro1Sik=";
   };
 
   dependencies =
