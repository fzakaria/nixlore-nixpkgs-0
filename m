From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] memtailor: 1.4 -> 1.5
Date: Mon, 09 Nov 2026 21:46:33 +0000
Message-ID: <585715.patch.0e14876fe08c@nixpkgs.nixlore.dev>
In-Reply-To: <585715@nixpkgs.nixlore.dev>
References: <585715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585715/commits/0e14876fe08c01010db927b291473bca2a05832b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/memtailor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/memtailor/package.nix b/pkgs/by-name/me/memtailor/package.nix
index ddfb329286af..48ad05ef344c 100644
--- a/pkgs/by-name/me/memtailor/package.nix
+++ b/pkgs/by-name/me/memtailor/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "memtailor";
-  version = "1.4";
+  version = "1.5";
 
   src = fetchFromGitHub {
     owner = "Macaulay2";
     repo = "memtailor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cpM/oa4GAKDxs6yrxHngpvam18cGA2u9Ftvd2WW4vdI=";
+    hash = "sha256-efFsGy0ezQrNHWn7VX1hNJ7oln+aLu/JFjUEtyakEyY=";
   };
 
   nativeBuildInputs = [
