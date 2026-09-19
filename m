From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sift: 0.9.0 -> 0.9.2
Date: Sat, 19 Sep 2026 17:35:36 +0000
Message-ID: <564992.patch.5fa5ecba218e@nixpkgs.nixlore.dev>
In-Reply-To: <564992@nixpkgs.nixlore.dev>
References: <564992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564992/commits/5fa5ecba218e5e2ab5c01669e1e2be8baea8e3bc
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sift/package.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/si/sift/package.nix b/pkgs/by-name/si/sift/package.nix
index 80f8c61f132f..2ace752885f6 100644
--- a/pkgs/by-name/si/sift/package.nix
+++ b/pkgs/by-name/si/sift/package.nix
@@ -2,30 +2,21 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  fetchpatch,
   installShellFiles,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "sift";
-  version = "0.9.0";
+  version = "0.9.2";
 
   src = fetchFromGitHub {
     owner = "svent";
     repo = "sift";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-IZ4Hwg5NzdSXtrIDNxtkzquuiHQOmLV1HSx8gpwE/i0=";
+    hash = "sha256-VH15TQ4LJt5koEmwDZtN7QRKBYCcJQzoEe/J2r6cNMw=";
   };
 
-  vendorHash = "sha256-y883la4R4jhsS99/ohgBC9SHggybAq9hreda6quG3IY=";
-
-  patches = [
-    # Add Go Modules support
-    (fetchpatch {
-      url = "https://github.com/svent/sift/commit/b56fb3d0fd914c8a6c08b148e15dd8a07c7d8a5a.patch";
-      hash = "sha256-mFCEpkgQ8XDPRQ3yKDZ5qY9tKGSuHs+RnhMeAlx33Ng=";
-    })
-  ];
+  vendorHash = "sha256-R1drGtR4jwB+1X++md3o0aEFm7g3IPrr5JbutrarKjY=";
 
   nativeBuildInputs = [ installShellFiles ];
 
