From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-credential-aol: 5.6.2 -> 5.9.1
Date: Sat, 18 Apr 2026 11:42:50 +0000
Message-ID: <511139.patch.30376c26dcb2@nixpkgs.nixlore.dev>
In-Reply-To: <511139@nixpkgs.nixlore.dev>
References: <511139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511139/commits/30376c26dcb27bc028d5f467f659edf399e97ec9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-credential-email/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-credential-email/package.nix b/pkgs/by-name/gi/git-credential-email/package.nix
index ff5bc799e890..2a52fa750766 100644
--- a/pkgs/by-name/gi/git-credential-email/package.nix
+++ b/pkgs/by-name/gi/git-credential-email/package.nix
@@ -26,13 +26,13 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   inherit pname;
-  version = "5.6.2";
+  version = "5.9.1";
 
   src = fetchFromGitHub {
     owner = "AdityaGarg8";
     repo = "git-credential-email";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pW13tOPOyS5EorR1C/WEpJpu2ilCA4s8N7GkXoyPv7U=";
+    hash = "sha256-QcPsd9iAzxF04+GuHe4gVJoJPtSyj/nHQ/PpNYyc72w=";
   };
 
   dependencies =
