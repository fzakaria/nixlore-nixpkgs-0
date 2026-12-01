From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rofi-unwrapped: 2.1.1 -> 2.1.2
Date: Tue, 01 Dec 2026 01:01:58 +0000
Message-ID: <595893.patch.91359830b4e7@nixpkgs.nixlore.dev>
In-Reply-To: <595893@nixpkgs.nixlore.dev>
References: <595893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595893/commits/91359830b4e778443b171dcb667531a92b7f81f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rofi-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/rofi-unwrapped/package.nix b/pkgs/by-name/ro/rofi-unwrapped/package.nix
index 86bd2b63d9bd..2eebfb7ca7ca 100644
--- a/pkgs/by-name/ro/rofi-unwrapped/package.nix
+++ b/pkgs/by-name/ro/rofi-unwrapped/package.nix
@@ -35,14 +35,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rofi-unwrapped";
-  version = "2.1.1";
+  version = "2.1.2";
 
   src = fetchFromGitHub {
     owner = "davatorium";
     repo = "rofi";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-5XFz01UtF1LUR5Hcvdcs+svSQGedzDYgnUSt7iN3cV4=";
+    hash = "sha256-8WWJ5nUktpFK6w59WvNGOPOcVci7jhn9iprt3UQI22c=";
   };
 
   preConfigure = ''
