From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tixati: 3.42 -> 3.44
Date: Tue, 23 Jun 2026 16:59:52 +0000
Message-ID: <534660.patch.5daf00f02c65@nixpkgs.nixlore.dev>
In-Reply-To: <534660@nixpkgs.nixlore.dev>
References: <534660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534660/commits/5daf00f02c652bf9a0cbbea9a40dd37756b4967a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tixati/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/tixati/package.nix b/pkgs/by-name/ti/tixati/package.nix
index b9855e6566e7..092996623cf8 100644
--- a/pkgs/by-name/ti/tixati/package.nix
+++ b/pkgs/by-name/ti/tixati/package.nix
@@ -15,11 +15,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tixati";
-  version = "3.42";
+  version = "3.44";
 
   src = fetchurl {
     url = "https://download.tixati.com/tixati-${finalAttrs.version}-1.x86_64.manualinstall.tar.gz";
-    hash = "sha256-tuejoQQ3W9PyvABPieiYle3QYy2JKNqDvRlorSxPuHc=";
+    hash = "sha256-OwYAGaSOt6m3vQFGCszrxAeeGjEF6nfsZszXvJX4kR8=";
   };
 
   nativeBuildInputs = [ autoPatchelfHook ];
