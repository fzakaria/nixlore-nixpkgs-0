From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlp: 1.10.2 -> 1.11.0
Date: Thu, 12 Nov 2026 10:53:38 +0000
Message-ID: <587123.patch.a8a351bb7922@nixpkgs.nixlore.dev>
In-Reply-To: <587123@nixpkgs.nixlore.dev>
References: <587123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587123/commits/a8a351bb79222218a626502895912a14889e6899
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tlp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/tlp/default.nix b/pkgs/tools/misc/tlp/default.nix
index c7c8d464f1d1..a24854aa7a7d 100644
--- a/pkgs/tools/misc/tlp/default.nix
+++ b/pkgs/tools/misc/tlp/default.nix
@@ -30,13 +30,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "tlp";
-  version = "1.10.2";
+  version = "1.11.0";
 
   src = fetchFromGitHub {
     owner = "linrunner";
     repo = "TLP";
     tag = finalAttrs.version;
-    hash = "sha256-/xTg53eJ+AKrlG++nQGLsosaWzg1JrwGIGB2+h0MZDI=";
+    hash = "sha256-EvE34TlrtUZW4vVkULmTY02WSlO9/znyrMkWUQHm7io=";
   };
 
   # XXX: See patch files for relevant explanations.
