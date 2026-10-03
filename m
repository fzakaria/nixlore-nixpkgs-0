From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] katawa-shoujo-re-engineered: 2.0.4 -> 2.0.5
Date: Sat, 03 Oct 2026 17:44:31 +0000
Message-ID: <569906.patch.8af1a6d0ab70@nixpkgs.nixlore.dev>
In-Reply-To: <569906@nixpkgs.nixlore.dev>
References: <569906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569906/commits/8af1a6d0ab70634dfbe6819eed1cc8d999455689
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/katawa-shoujo-re-engineered/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/katawa-shoujo-re-engineered/package.nix b/pkgs/by-name/ka/katawa-shoujo-re-engineered/package.nix
index 51c2617661f3..0b021c7e8f1c 100644
--- a/pkgs/by-name/ka/katawa-shoujo-re-engineered/package.nix
+++ b/pkgs/by-name/ka/katawa-shoujo-re-engineered/package.nix
@@ -10,14 +10,14 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "katawa-shoujo-re-engineered";
-  version = "2.0.4";
+  version = "2.0.5";
 
   src = fetchFromCodeberg {
     # GitHub mirror at fleetingheart/ksre
     owner = "fhs";
     repo = "katawa-shoujo-re-engineered";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-L8KYGV2sYXqjCppzlO40jzpusN85eOwR+muGK0SiXeA=";
+    hash = "sha256-x04Hv9m50q/QCSPnMP/HHxtjvmQeS3G00kUVeqtdV2k=";
   };
 
   desktopItems = [
