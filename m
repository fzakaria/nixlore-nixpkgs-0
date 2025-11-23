From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] watchdogd: 4.0 -> 4.1
Date: Sun, 23 Nov 2025 18:32:21 +0000
Message-ID: <464347.patch.e1a13120ce49@nixpkgs.nixlore.dev>
In-Reply-To: <464347@nixpkgs.nixlore.dev>
References: <464347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464347/commits/e1a13120ce4990c87cbe8f06b18f263d6cda1759
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/watchdogd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/watchdogd/package.nix b/pkgs/by-name/wa/watchdogd/package.nix
index d66f8da8057f..563d56b96f8f 100644
--- a/pkgs/by-name/wa/watchdogd/package.nix
+++ b/pkgs/by-name/wa/watchdogd/package.nix
@@ -11,13 +11,13 @@
 }:
 stdenv.mkDerivation rec {
   pname = "watchdogd";
-  version = "4.0";
+  version = "4.1";
 
   src = fetchFromGitHub {
     owner = "troglobit";
     repo = "watchdogd";
     rev = version;
-    hash = "sha256-JNJj0CJGJXuIRpob2RXYqDRrU4Cn20PRxOjQ6TFsVYQ=";
+    hash = "sha256-Q3j16hxDwusZdmIjHm/CVi7VrwRziPGERAvJ3F/Bvdg=";
   };
 
   nativeBuildInputs = [
