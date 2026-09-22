From: "Jennifer Graul" <jgraul@relaix.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastnetmon-advanced: 2.0.383 -> 2.0.284
Date: Tue, 22 Sep 2026 07:12:09 +0000
Message-ID: <565761.patch.e6b8f7787d3f@nixpkgs.nixlore.dev>
In-Reply-To: <565761@nixpkgs.nixlore.dev>
References: <565761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565761/commits/e6b8f7787d3ff1675a6a6717acac073db2d7958c
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastnetmon-advanced/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fastnetmon-advanced/package.nix b/pkgs/by-name/fa/fastnetmon-advanced/package.nix
index 720ff4c03852..d44aef813ca3 100644
--- a/pkgs/by-name/fa/fastnetmon-advanced/package.nix
+++ b/pkgs/by-name/fa/fastnetmon-advanced/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation rec {
   pname = "fastnetmon-advanced";
-  version = "2.0.383";
+  version = "2.0.384";
 
   src = fetchurl {
     url = "https://noble.ubuntu.repo.fastnetmon.com/pool/stable/f/fa/fastnetmon_${version}_amd64.deb";
-    hash = "sha256-n43LDnkk5cMvnfbHc8MtR+zmQok7DEbUwR0ZeHOq2UY=";
+    hash = "sha256-UiV1kUuYD2gynYqMQXTYFuY0IILAYl5FA0DNAxMUFbQ=";
   };
 
   nativeBuildInputs = [
