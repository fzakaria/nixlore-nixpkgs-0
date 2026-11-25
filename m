From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] pix: 3.4.13 -> 3.4.14
Date: Wed, 25 Nov 2026 13:00:29 +0000
Message-ID: <593056.patch.62642c3a2498@nixpkgs.nixlore.dev>
In-Reply-To: <593056@nixpkgs.nixlore.dev>
References: <593056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593056/commits/62642c3a249897209f1c6ce5bbd6c2b67c39c194
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/pix/compare/3.4.13...3.4.14
---
 pkgs/by-name/pi/pix/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pix/package.nix b/pkgs/by-name/pi/pix/package.nix
index 4181ab717a98..e1e190edc8c3 100644
--- a/pkgs/by-name/pi/pix/package.nix
+++ b/pkgs/by-name/pi/pix/package.nix
@@ -35,13 +35,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pix";
-  version = "3.4.13";
+  version = "3.4.14";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "pix";
     rev = finalAttrs.version;
-    hash = "sha256-wMNBeu+vccl7RKfuel0KkgqK7l1JerPmZaxFIOAbYag=";
+    hash = "sha256-9KFn8z4P3Z465LXS4YUXqvrILi/hBvNmHVJBIdiZPvs=";
   };
 
   nativeBuildInputs = [
