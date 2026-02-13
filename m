From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libwhich: 1.2.0 -> 1.3.0
Date: Fri, 13 Feb 2026 19:58:44 +0000
Message-ID: <490205.patch.75c9c7de9971@nixpkgs.nixlore.dev>
In-Reply-To: <490205@nixpkgs.nixlore.dev>
References: <490205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490205/commits/75c9c7de9971c5e4ee5ac52d8c915d4db9179888
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libwhich/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libwhich/package.nix b/pkgs/by-name/li/libwhich/package.nix
index 008e734c02d1..5d50f149f89d 100644
--- a/pkgs/by-name/li/libwhich/package.nix
+++ b/pkgs/by-name/li/libwhich/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libwhich";
-  version = "1.2.0";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "vtjnash";
     repo = "libwhich";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-JNIWdI12sL3TZqVA3GeH0KbgqFDbMsEdecea3392Goc=";
+    sha256 = "sha256-Or436P5O7k/KGhEyDMjag+s9uxstq7k780Cl7sZYFjs=";
   };
 
   installPhase = ''
