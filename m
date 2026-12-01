From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upx: 5.3.0 -> 5.3.1
Date: Tue, 01 Dec 2026 01:56:55 +0000
Message-ID: <595903.patch.0c2235c59cff@nixpkgs.nixlore.dev>
In-Reply-To: <595903@nixpkgs.nixlore.dev>
References: <595903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595903/commits/0c2235c59cfff166e6d026998785f80cc168b1a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/upx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/up/upx/package.nix b/pkgs/by-name/up/upx/package.nix
index 1c5522a42fba..1c74fc36fd25 100644
--- a/pkgs/by-name/up/upx/package.nix
+++ b/pkgs/by-name/up/upx/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "upx";
-  version = "5.3.0";
+  version = "5.3.1";
   src = fetchFromGitHub {
     owner = "upx";
     repo = "upx";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-F6Ini3KYN/ZxjcpOC9ra4DfQrDuOWTNHWoaUNsMh1V0=";
+    hash = "sha256-UcqARrjGPdMjmZOqeqw0zoyxReCwyGL/lEQPvfI2YJs=";
   };
 
   nativeBuildInputs = [ cmake ];
