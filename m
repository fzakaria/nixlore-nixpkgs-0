From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cminpack: 1.3.11 -> 1.3.16
Date: Sun, 19 Jul 2026 00:54:13 +0000
Message-ID: <543374.patch.f520a0a88044@nixpkgs.nixlore.dev>
In-Reply-To: <543374@nixpkgs.nixlore.dev>
References: <543374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543374/commits/f520a0a880443e05c43f48a4d8e2a97e88c4479c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cminpack/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cm/cminpack/package.nix b/pkgs/by-name/cm/cminpack/package.nix
index 29f112e5ff3f..96a32aa19152 100644
--- a/pkgs/by-name/cm/cminpack/package.nix
+++ b/pkgs/by-name/cm/cminpack/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cminpack";
-  version = "1.3.11";
+  version = "1.3.16";
 
   src = fetchFromGitHub {
     owner = "devernay";
     repo = "cminpack";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-GF9HiITX/XV8hXrp5lJw2XM0Zyb/CBkMZkRFBbQj03A=";
+    hash = "sha256-wtCV+V5J9dOKHchtQn9KFThT4ULXzpJAEriVyQ+vQao=";
   };
 
   postPatch = ''
