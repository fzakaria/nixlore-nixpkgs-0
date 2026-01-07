From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mozhi: 0-unstable-2025-09-19 -> 0-unstable-2026-01-10
Date: Wed, 07 Jan 2026 21:59:29 +0000
Message-ID: <477884.patch.ee8a2156cc33@nixpkgs.nixlore.dev>
In-Reply-To: <477884@nixpkgs.nixlore.dev>
References: <477884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477884/commits/ee8a2156cc33079eb18636fe97a4d74dce127099
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/aryak/mozhi/compare/67f216b3fa9edb3b3ec995a4a6fb6777ea934177...6b3f675b8d4c8fb852e88f0696d0c4d72516e618
---
 pkgs/by-name/mo/mozhi/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mo/mozhi/package.nix b/pkgs/by-name/mo/mozhi/package.nix
index 7a1a61415a33..a47bf73ce67f 100644
--- a/pkgs/by-name/mo/mozhi/package.nix
+++ b/pkgs/by-name/mo/mozhi/package.nix
@@ -6,17 +6,17 @@
 }:
 buildGoModule {
   pname = "mozhi";
-  version = "0-unstable-2025-09-19";
+  version = "0-unstable-2026-01-10";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "aryak";
     repo = "mozhi";
-    rev = "67f216b3fa9edb3b3ec995a4a6fb6777ea934177";
-    hash = "sha256-fQkOyfuBbRLvCzwv7kT1AEJUAWQshWOZDTYfp7plkag=";
+    rev = "6b3f675b8d4c8fb852e88f0696d0c4d72516e618";
+    hash = "sha256-O+heptNxkckcYxUi1QZUBun0F3zquGp5gPVsuWThajQ=";
   };
 
-  vendorHash = "sha256-ptwP+ZuuzxRpIuNDoXnAML1KYEh9zTBcOs9YTI8z63A=";
+  vendorHash = "sha256-PiduR6mEATCKMi1lvKx4lpuSvNAyMhdeI/pRrsgGNx8=";
 
   passthru.updateScript = unstableGitUpdater { };
 
