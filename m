From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] katriawm: 26.03 -> 26.08
Date: Sun, 12 Jul 2026 22:30:54 +0000
Message-ID: <541233.patch.3fae8b9a197d@nixpkgs.nixlore.dev>
In-Reply-To: <541233@nixpkgs.nixlore.dev>
References: <541233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541233/commits/3fae8b9a197dc02732c461247fe8dfb15b482fbf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/katriawm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/katriawm/package.nix b/pkgs/by-name/ka/katriawm/package.nix
index e469f924206e..19040253d320 100644
--- a/pkgs/by-name/ka/katriawm/package.nix
+++ b/pkgs/by-name/ka/katriawm/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "katriawm";
-  version = "26.03";
+  version = "26.08";
 
   src = fetchzip {
     url = "https://www.uninformativ.de/git/katriawm/archives/katriawm-v${finalAttrs.version}.tar.gz";
-    hash = "sha256-vnnc5SkNzCLZTBxKcaHDo9F5f++7dtESD5hOB0zrxjo=";
+    hash = "sha256-q7HwQd/19eV8g2FAJypWWgj7tKphqIL1VusjXtBSnpY=";
   };
 
   nativeBuildInputs = [ pkg-config ];
