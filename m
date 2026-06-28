From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] galene: 1.0 -> 1.2.1
Date: Sun, 28 Jun 2026 17:58:31 +0000
Message-ID: <536386.patch.c5117a2b1b06@nixpkgs.nixlore.dev>
In-Reply-To: <536386@nixpkgs.nixlore.dev>
References: <536386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536386/commits/c5117a2b1b0698396f2027b7312d6bf4dd34d4e7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/galene/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ga/galene/package.nix b/pkgs/by-name/ga/galene/package.nix
index ae7897699aa3..6e3bf21bcc0e 100644
--- a/pkgs/by-name/ga/galene/package.nix
+++ b/pkgs/by-name/ga/galene/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "galene";
-  version = "1.0";
+  version = "1.2.1";
 
   src = fetchFromGitHub {
     owner = "jech";
     repo = "galene";
     tag = "galene-${finalAttrs.version}";
-    hash = "sha256-+ERoH2DsEMJNs3eGTBr4I+2+EdEKBfWnVRFKZ8igA6g=";
+    hash = "sha256-1427Jnr8GJAVaVJiUdhWzsuG68eCp6QCUYvzXq5EwT0=";
   };
 
-  vendorHash = "sha256-r9W/2Uead/EHKWnnJLL9bdA/MazLbe1UsgVXkPNFnxM=";
+  vendorHash = "sha256-gDn46qIYjAnPn8KmKpIIQrf6vZVtCHhAQ/+OvvWe37Q=";
 
   ldflags = [
     "-s"
