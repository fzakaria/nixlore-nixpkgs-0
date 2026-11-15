From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nwg-panel: 0.12.3 -> 0.12.4
Date: Sun, 15 Nov 2026 03:55:44 +0000
Message-ID: <588461.patch.6c0231f8ad7f@nixpkgs.nixlore.dev>
In-Reply-To: <588461@nixpkgs.nixlore.dev>
References: <588461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588461/commits/6c0231f8ad7fc8e709485506b7961f251cc633a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nw/nwg-panel/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nw/nwg-panel/package.nix b/pkgs/by-name/nw/nwg-panel/package.nix
index 0e1f2540047e..ab7928bf7d71 100644
--- a/pkgs/by-name/nw/nwg-panel/package.nix
+++ b/pkgs/by-name/nw/nwg-panel/package.nix
@@ -23,14 +23,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "nwg-panel";
-  version = "0.12.3";
+  version = "0.12.4";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "nwg-piotr";
     repo = "nwg-panel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZhNnhax3VPsDLtL8QW/iDlSvGpGjO2T99kcOZ6kb7IA=";
+    hash = "sha256-qV6KNRlhTAS9E8MMZwnsppgag5DeLPBUPGW7IqIN1ms=";
   };
 
   # No tests
