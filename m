From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tabiew: 0.15.1 -> 0.16.0
Date: Wed, 18 Nov 2026 21:07:21 +0000
Message-ID: <590071.patch.b44ad45861f4@nixpkgs.nixlore.dev>
In-Reply-To: <590071@nixpkgs.nixlore.dev>
References: <590071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590071/commits/b44ad45861f448153f35f591221520fdd785f51a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tabiew/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/tabiew/package.nix b/pkgs/by-name/ta/tabiew/package.nix
index edb407f57c71..6c0d87dc56bc 100644
--- a/pkgs/by-name/ta/tabiew/package.nix
+++ b/pkgs/by-name/ta/tabiew/package.nix
@@ -10,16 +10,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tabiew";
-  version = "0.15.1";
+  version = "0.16.0";
 
   src = fetchFromGitHub {
     owner = "shshemi";
     repo = "tabiew";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nsyCcdtGkPqmZBu7H7xRA60gB6aYCEr73/Lhx582fUY=";
+    hash = "sha256-SUOOU/0zBrmQGcCqUqt1lqTQ00I+PbRNrb7UuOY62MI=";
   };
 
-  cargoHash = "sha256-Hi36D/cmTLr2c4rMwggz/5bGhc7nI1I+YJPAj8XSOXE=";
+  cargoHash = "sha256-TWvLsvozAFVJuncjY7+wPPSa7cT716rjwyHxk7r4OI8=";
 
   nativeBuildInputs = [
     installShellFiles
