From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rofi-unwrapped: 2.1.0 -> 2.1.1
Date: Fri, 20 Nov 2026 11:40:52 +0000
Message-ID: <590827.patch.df9b8ac20006@nixpkgs.nixlore.dev>
In-Reply-To: <590827@nixpkgs.nixlore.dev>
References: <590827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590827/commits/df9b8ac200062b5cbca7745e9066492f229a0bae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rofi-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/rofi-unwrapped/package.nix b/pkgs/by-name/ro/rofi-unwrapped/package.nix
index 2a79e60bb1be..86bd2b63d9bd 100644
--- a/pkgs/by-name/ro/rofi-unwrapped/package.nix
+++ b/pkgs/by-name/ro/rofi-unwrapped/package.nix
@@ -35,14 +35,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rofi-unwrapped";
-  version = "2.1.0";
+  version = "2.1.1";
 
   src = fetchFromGitHub {
     owner = "davatorium";
     repo = "rofi";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-4SyFKqv5rm+R2fbzc9dUeE7CEIr/ZGGRrXqJhiYCJHs=";
+    hash = "sha256-5XFz01UtF1LUR5Hcvdcs+svSQGedzDYgnUSt7iN3cV4=";
   };
 
   preConfigure = ''
