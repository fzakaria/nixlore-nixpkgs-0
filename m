From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] credential-detector: 1.14.3 -> 1.14.6
Date: Thu, 12 Feb 2026 08:24:16 +0000
Message-ID: <489718.patch.e992831ba62c@nixpkgs.nixlore.dev>
In-Reply-To: <489718@nixpkgs.nixlore.dev>
References: <489718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489718/commits/e992831ba62ce6be69b9d15f3d369c308181a771
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ynori7/credential-detector/compare/v1.14.3...v1.14.6
---
 pkgs/by-name/cr/credential-detector/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cr/credential-detector/package.nix b/pkgs/by-name/cr/credential-detector/package.nix
index 5c090e456cfe..e5d2be3589bf 100644
--- a/pkgs/by-name/cr/credential-detector/package.nix
+++ b/pkgs/by-name/cr/credential-detector/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "credential-detector";
-  version = "1.14.3";
+  version = "1.14.6";
 
   src = fetchFromGitHub {
     owner = "ynori7";
     repo = "credential-detector";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-20ySTLpjTc1X0iJsbzbeLmWF0xYzzREGOqEWrB2X1GQ=";
+    hash = "sha256-15v+2rBEC7/bwDt+HKnQmObsqyFkLSdCZSpGN2nfius=";
   };
 
-  vendorHash = "sha256-VWmfATUbfnI3eJbFTUp6MR1wGESuI15PHZWuon5M5rg=";
+  vendorHash = "sha256-U6/xFRi0Xr8sVhhokmkBLCd7zqe+4A9rhNTNG/XIjSw=";
 
   ldflags = [
     "-s"
