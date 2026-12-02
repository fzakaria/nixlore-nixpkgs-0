From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kn: 1.24.0 -> 1.24.1
Date: Wed, 02 Dec 2026 00:50:53 +0000
Message-ID: <596363.patch.4231765bb65a@nixpkgs.nixlore.dev>
In-Reply-To: <596363@nixpkgs.nixlore.dev>
References: <596363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596363/commits/4231765bb65a9af4ef709269157c637246b200aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kn/kn/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/kn/kn/package.nix b/pkgs/by-name/kn/kn/package.nix
index b2761a7c7d71..a14b5b21f509 100644
--- a/pkgs/by-name/kn/kn/package.nix
+++ b/pkgs/by-name/kn/kn/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "kn";
-  version = "1.24.0";
+  version = "1.24.1";
 
   src = fetchFromGitHub {
     owner = "knative";
     repo = "client";
     tag = "knative-v${finalAttrs.version}";
-    hash = "sha256-QvoXpheVxrPsANT1Ygb+YMknU9CkI56N+ij7g827vL4=";
+    hash = "sha256-NWNEGMDnClAXPy1uGtIVyrQ7mkbR1BHkWDFEUSXbEpM=";
   };
 
-  vendorHash = "sha256-S5qavNcoitV5diz7s8Mv3bL/UVYEmy8uaTjPJqumI/o=";
+  vendorHash = "sha256-FPWlGVXCQmVoA/cn0ueDGsqpv2I4M3P32Fktva13PJs=";
 
   env.GOWORK = "off";
 
