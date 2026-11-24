From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shotcut: 26.10.30 -> 26.11.15
Date: Tue, 24 Nov 2026 05:33:26 +0000
Message-ID: <592428.patch.e38bd5a35854@nixpkgs.nixlore.dev>
In-Reply-To: <592428@nixpkgs.nixlore.dev>
References: <592428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592428/commits/e38bd5a35854327ee113b012362a568b2a7e00b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shotcut/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shotcut/package.nix b/pkgs/by-name/sh/shotcut/package.nix
index b0c8652b32ca..a735f9ae0c48 100644
--- a/pkgs/by-name/sh/shotcut/package.nix
+++ b/pkgs/by-name/sh/shotcut/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shotcut";
-  version = "26.10.30";
+  version = "26.11.15";
 
   src = fetchFromGitHub {
     owner = "mltframework";
     repo = "shotcut";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GXHDYK8x43gG+Yml0T1ww4wT6tUOoxjOB/jQzTb3qpo=";
+    hash = "sha256-5fkpMg46nINLjepAvJJtphGlMFk4dSpQr8GvwJMXIno=";
   };
 
   nativeBuildInputs = [
