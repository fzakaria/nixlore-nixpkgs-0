From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openshift: 4.16.0 -> 4.19.0-202505210330
Date: Tue, 21 Oct 2025 03:54:17 +0000
Message-ID: <454083.patch.91bd434fbbf4@nixpkgs.nixlore.dev>
In-Reply-To: <454083@nixpkgs.nixlore.dev>
References: <454083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454083/commits/91bd434fbbf4e6d9cec252d6303c39ee588f01bc
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openshift/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/openshift/package.nix b/pkgs/by-name/op/openshift/package.nix
index ccb6dc93ba17..6c32485cda43 100644
--- a/pkgs/by-name/op/openshift/package.nix
+++ b/pkgs/by-name/op/openshift/package.nix
@@ -10,14 +10,14 @@
 }:
 buildGoModule rec {
   pname = "openshift";
-  version = "4.16.0";
-  gitCommit = "fa84651";
+  version = "4.19.0-202505210330";
+  gitCommit = "8f1c8b5";
 
   src = fetchFromGitHub {
     owner = "openshift";
     repo = "oc";
-    rev = "fa846511dbeb7e08cf77265056397283c6c896f9";
-    hash = "sha256-mGItCpZQqQOKoNm2amwpHrEIcZdVNirQFa7DGvmnR9s=";
+    tag = "openshift-clients-${version}";
+    hash = "sha256-EIsK73zSozqBOFZalURNcamk5FRDusUEhXtup60c2zQ=";
   };
 
   vendorHash = null;
