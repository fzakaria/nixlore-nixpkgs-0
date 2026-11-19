From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osslsigncode: 2.15 -> 2.16
Date: Thu, 19 Nov 2026 00:32:20 +0000
Message-ID: <590177.patch.da56b411f66f@nixpkgs.nixlore.dev>
In-Reply-To: <590177@nixpkgs.nixlore.dev>
References: <590177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590177/commits/da56b411f66f1a3bc33f7730eb0572baff03d09f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osslsigncode/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/os/osslsigncode/package.nix b/pkgs/by-name/os/osslsigncode/package.nix
index a594864d99d9..7082c874d07b 100644
--- a/pkgs/by-name/os/osslsigncode/package.nix
+++ b/pkgs/by-name/os/osslsigncode/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "osslsigncode";
-  version = "2.15";
+  version = "2.16";
 
   src = fetchFromGitHub {
     owner = "mtrojnar";
     repo = "osslsigncode";
     rev = finalAttrs.version;
-    sha256 = "sha256-MMfCxDQ556YkRudDblDAz/ws0L5qn+X5/HbmYymEZPM=";
+    sha256 = "sha256-l2cX7yQyTEcjk57g5XVxHYVoE+1MntMUyMrogJNr9BI=";
   };
 
   nativeBuildInputs = [
