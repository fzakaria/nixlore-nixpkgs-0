From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mktxp: 1.2.17 -> 1.2.18
Date: Tue, 30 Jun 2026 00:25:02 +0000
Message-ID: <536849.patch.053662c638db@nixpkgs.nixlore.dev>
In-Reply-To: <536849@nixpkgs.nixlore.dev>
References: <536849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536849/commits/053662c638dbedab77dfde8f71c92d6ba13b78e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mk/mktxp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mk/mktxp/package.nix b/pkgs/by-name/mk/mktxp/package.nix
index 932179f497d6..6fcac4d8f6fd 100644
--- a/pkgs/by-name/mk/mktxp/package.nix
+++ b/pkgs/by-name/mk/mktxp/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 }:
 let
-  version = "1.2.17";
+  version = "1.2.18";
 in
 python3Packages.buildPythonApplication {
   pname = "mktxp";
@@ -15,7 +15,7 @@ python3Packages.buildPythonApplication {
     owner = "akpw";
     repo = "mktxp";
     tag = "v${version}";
-    hash = "sha256-SFnLLmtRF5JT1a78R0lwB+9XTJXW0fLyVJkN5xD3NIw=";
+    hash = "sha256-+alp8DVMbaQpyhjBMTRtdMlBPUZtqPyyClzFDxaV4dw=";
   };
 
   nativeBuildInputs = with python3Packages; [
