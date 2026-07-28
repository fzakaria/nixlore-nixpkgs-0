From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] debcraft: 0.9.2 -> 0.9.3
Date: Tue, 28 Jul 2026 01:09:23 +0000
Message-ID: <546511.patch.be41645c2461@nixpkgs.nixlore.dev>
In-Reply-To: <546511@nixpkgs.nixlore.dev>
References: <546511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546511/commits/be41645c2461e894eaa81ae0fd8351d56cbed3e9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/debcraft/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/debcraft/package.nix b/pkgs/by-name/de/debcraft/package.nix
index 02a68241fbad..3831018e8c21 100644
--- a/pkgs/by-name/de/debcraft/package.nix
+++ b/pkgs/by-name/de/debcraft/package.nix
@@ -6,14 +6,14 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "debcraft";
-  version = "0.9.2";
+  version = "0.9.3";
 
   src = fetchFromGitLab {
     domain = "salsa.debian.org";
     owner = "debian";
     repo = "debcraft";
     tag = "debian/${finalAttrs.version}";
-    hash = "sha256-U8qWT26qno2zpfdsLqlqZg0SipvHCN6dUjUCjGuyrkY=";
+    hash = "sha256-o/rFKsAryj+lFaRpKD1x1z+2XgnuXmZsaTKGhJdU1Zo=";
   };
 
   strictDeps = true;
