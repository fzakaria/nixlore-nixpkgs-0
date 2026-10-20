From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opn2bankeditor: 1.3-unstable-2026-09-28 -> 1.3-unstable-2026-10-11
Date: Tue, 20 Oct 2026 10:34:47 +0000
Message-ID: <576328.patch.0e03641841ae@nixpkgs.nixlore.dev>
In-Reply-To: <576328@nixpkgs.nixlore.dev>
References: <576328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576328/commits/0e03641841ae1a747640d74057548cf77a1b8de3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opn2bankeditor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opn2bankeditor/package.nix b/pkgs/by-name/op/opn2bankeditor/package.nix
index a124a4e18867..f46935c8b709 100644
--- a/pkgs/by-name/op/opn2bankeditor/package.nix
+++ b/pkgs/by-name/op/opn2bankeditor/package.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opn2bankeditor";
-  version = "1.3-unstable-2026-09-28";
+  version = "1.3-unstable-2026-10-11";
 
   src = fetchFromGitHub {
     owner = "Wohlstand";
     repo = "opn2bankeditor";
-    rev = "7775c5ff686d6bbd1e54fbb10c2128aa22404c27";
+    rev = "0236eb898830dcbc5bdf375f83e3ec3ba9f1d088";
     fetchSubmodules = true;
-    hash = "sha256-I+WgNvyFLJgHCdTDAzaW/7M6BRb/plhhrlpGA41a06E=";
+    hash = "sha256-2FuFgmi+zG1Ayu6Z/CuNvdIcU8PQOThN9pRgxRz/egY=";
   };
 
   nativeBuildInputs = [
