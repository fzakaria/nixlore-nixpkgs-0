From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.questo: 0.4.1 -> 0.4.2
Date: Sat, 06 Dec 2025 22:49:16 +0000
Message-ID: <468558.patch.2e78d8c8d9cd@nixpkgs.nixlore.dev>
In-Reply-To: <468558@nixpkgs.nixlore.dev>
References: <468558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468558/commits/2e78d8c8d9cd6a6deb5d881fd2f970eb99b84e8d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/questo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/questo/default.nix b/pkgs/development/python-modules/questo/default.nix
index 3523e94d9223..8f0f536efbf4 100644
--- a/pkgs/development/python-modules/questo/default.nix
+++ b/pkgs/development/python-modules/questo/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "questo";
-  version = "0.4.1";
+  version = "0.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "petereon";
     repo = "questo";
     rev = "v${version}";
-    hash = "sha256-XCxSH2TSU4YdfyqfLpVSEeDeU1S24C+NezP1IL5qj/4=";
+    hash = "sha256-1T8HRgIW9P5iX1a75Bn9XqiVMCPtL7tdQTpixPbTbv0=";
   };
 
   build-system = [
