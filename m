From: "Lukas Lihotzki" <lukas@lihotzki.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upx: 5.2.1 -> 5.3.0
Date: Sun, 01 Nov 2026 17:10:09 +0000
Message-ID: <581839.patch.97d1df7adf8c@nixpkgs.nixlore.dev>
In-Reply-To: <581839@nixpkgs.nixlore.dev>
References: <581839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581839/commits/97d1df7adf8c3a5f7f0b0a3693c84165034e6a16
X-GitHub-Login: lukaslihotzki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/upx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/up/upx/package.nix b/pkgs/by-name/up/upx/package.nix
index 747e1dee1626..1c5522a42fba 100644
--- a/pkgs/by-name/up/upx/package.nix
+++ b/pkgs/by-name/up/upx/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "upx";
-  version = "5.2.1";
+  version = "5.3.0";
   src = fetchFromGitHub {
     owner = "upx";
     repo = "upx";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-Fy+BqntQcHLo5FGhWTP6gqe5OIGC6w7SMc+tlV+VqCM=";
+    hash = "sha256-F6Ini3KYN/ZxjcpOC9ra4DfQrDuOWTNHWoaUNsMh1V0=";
   };
 
   nativeBuildInputs = [ cmake ];
