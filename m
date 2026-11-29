From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nh: 4.5.1 -> 4.5.2
Date: Sun, 29 Nov 2026 00:31:58 +0000
Message-ID: <594812.patch.e92ba90c7017@nixpkgs.nixlore.dev>
In-Reply-To: <594812@nixpkgs.nixlore.dev>
References: <594812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594812/commits/e92ba90c701798c87ba9a92a407fc5b243e12db9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I4a7b80c7e1e228ec92b62d13d037b7156a6a6964
(cherry picked from commit c1743ddb480f47f8e330815a94fe9a29b0e0f1e1)
---
 pkgs/by-name/nh/nh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nh/nh/package.nix b/pkgs/by-name/nh/nh/package.nix
index f8de20c9ec96..e2ba329c44f6 100644
--- a/pkgs/by-name/nh/nh/package.nix
+++ b/pkgs/by-name/nh/nh/package.nix
@@ -15,13 +15,13 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nh";
-  version = "4.5.1";
+  version = "4.5.2";
 
   src = fetchFromGitHub {
     owner = "nix-community";
     repo = "nh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OMbnPuFzKXbkzn4mHXH+ILLHcmerzMC0dKeG4cxbtlE=";
+    hash = "sha256-pcukQMZ+dkuwoH5hC7hcU6wPYeHFxd5tjyoZXUYR/WQ=";
   };
 
   __structuredAttrs = true;
@@ -115,7 +115,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       rm $out/bin/xtask
     '';
 
-  cargoHash = "sha256-JSPuhEEFRVvnCG+Zb35BIb7ANB9z/H3KhdNky7Roc5Q=";
+  cargoHash = "sha256-+DhqaVhtXY+/0jJdDUMkni/Wq9tAjQHVmnGf5NQWUTk=";
 
   passthru.updateScript = nix-update-script { };
 
