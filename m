From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kn: 1.23.0 -> 1.24.0
Date: Wed, 28 Oct 2026 01:03:58 +0000
Message-ID: <579877.patch.8129aefc4572@nixpkgs.nixlore.dev>
In-Reply-To: <579877@nixpkgs.nixlore.dev>
References: <579877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579877/commits/8129aefc457213fa82a5dd11eaf4dabac727c902
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kn/kn/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/kn/kn/package.nix b/pkgs/by-name/kn/kn/package.nix
index 7a0c955cf25b..b2761a7c7d71 100644
--- a/pkgs/by-name/kn/kn/package.nix
+++ b/pkgs/by-name/kn/kn/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "kn";
-  version = "1.23.0";
+  version = "1.24.0";
 
   src = fetchFromGitHub {
     owner = "knative";
     repo = "client";
     tag = "knative-v${finalAttrs.version}";
-    hash = "sha256-Q0v+wFDSo/A7uvu3k7pqTCFowj8ujbgMLih/UUZTMvw=";
+    hash = "sha256-QvoXpheVxrPsANT1Ygb+YMknU9CkI56N+ij7g827vL4=";
   };
 
-  vendorHash = "sha256-eWEr0hIRcd6P8d0FqK2KgvJAY+na0gGccaEPNzmocoo=";
+  vendorHash = "sha256-S5qavNcoitV5diz7s8Mv3bL/UVYEmy8uaTjPJqumI/o=";
 
   env.GOWORK = "off";
 
