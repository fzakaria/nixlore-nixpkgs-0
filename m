From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gvm-libs: 23.17.0 -> 23.20.1
Date: Fri, 04 Dec 2026 22:13:41 +0000
Message-ID: <597690.patch.343c95b371a5@nixpkgs.nixlore.dev>
In-Reply-To: <597690@nixpkgs.nixlore.dev>
References: <597690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597690/commits/343c95b371a5b6a4470e961396b9eaf8f07a6df4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gv/gvm-libs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gv/gvm-libs/package.nix b/pkgs/by-name/gv/gvm-libs/package.nix
index 1bfc605b6bf1..a407fe38504b 100644
--- a/pkgs/by-name/gv/gvm-libs/package.nix
+++ b/pkgs/by-name/gv/gvm-libs/package.nix
@@ -26,13 +26,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gvm-libs";
-  version = "23.17.0";
+  version = "23.20.1";
 
   src = fetchFromGitHub {
     owner = "greenbone";
     repo = "gvm-libs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AA3hxonwTX5RkF9Cb7BKY0acvghdRitOB/hg+tDvFLE=";
+    hash = "sha256-fqSnGw8SW+LzNP6uIwAbZMFaxqlKPLyisVkC8+9cyEU=";
   };
 
   postPatch = ''
