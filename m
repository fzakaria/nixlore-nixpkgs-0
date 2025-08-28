From: "Rane" <rane+git@junkyard.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xen: fix script shebangs
Date: Thu, 28 Aug 2025 11:57:18 +0000
Message-ID: <437892.patch.ac7524639b5f@nixpkgs.nixlore.dev>
In-Reply-To: <437892@nixpkgs.nixlore.dev>
References: <437892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437892/commits/ac7524639b5f8dc95878a3bd3ef73def59c25247
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xen/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index baf02b924b10..9d6de3bcf682 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -43,6 +43,7 @@
   pandoc,
 
   # Scripts
+  bash,
   bridge-utils,
   coreutils,
   diffutils,
@@ -223,6 +224,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]);
 
   buildInputs = [
+    bash
     bzip2
     e2fsprogs.dev
     libnl
