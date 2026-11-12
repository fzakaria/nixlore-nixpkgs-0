From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exploitdb: 2026-10-27 -> 2026-11-12
Date: Thu, 12 Nov 2026 13:10:24 +0000
Message-ID: <587191.patch.6941fc8c64b0@nixpkgs.nixlore.dev>
In-Reply-To: <587191@nixpkgs.nixlore.dev>
References: <587191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587191/commits/6941fc8c64b08b638a88757e36847fe6dde05a2e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exploitdb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exploitdb/package.nix b/pkgs/by-name/ex/exploitdb/package.nix
index 075bc8b54e7e..bc5dcb7e7d0a 100644
--- a/pkgs/by-name/ex/exploitdb/package.nix
+++ b/pkgs/by-name/ex/exploitdb/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "exploitdb";
-  version = "2026-10-27";
+  version = "2026-11-12";
 
   src = fetchFromGitLab {
     owner = "exploit-database";
     repo = "exploitdb";
     tag = finalAttrs.version;
-    hash = "sha256-zAQhz2OUfExRzmj0Q7iwGmKACF/VkVuN89+cGaEW6B8=";
+    hash = "sha256-dQGYtM8sNpWwyOhfxIdwo1WxLnbVq3VairL13Yl1b68=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
