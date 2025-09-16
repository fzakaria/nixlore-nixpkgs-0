From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.csaps: 1.3.2 -> 1.3.3
Date: Tue, 16 Sep 2025 17:57:46 +0000
Message-ID: <443526.patch.fc2fb3bc4b01@nixpkgs.nixlore.dev>
In-Reply-To: <443526@nixpkgs.nixlore.dev>
References: <443526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443526/commits/fc2fb3bc4b01919306b902065f7a3ebf99d7fed4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/csaps/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/csaps/default.nix b/pkgs/development/python-modules/csaps/default.nix
index 96cfc2a8ce58..df2a58b56c7b 100644
--- a/pkgs/development/python-modules/csaps/default.nix
+++ b/pkgs/development/python-modules/csaps/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "csaps";
-  version = "1.3.2";
+  version = "1.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "espdev";
     repo = "csaps";
     tag = "v${version}";
-    hash = "sha256-T1B0ta104UKLCUc97RQrvUSFt8ZCn9Y1Qiqo4DKHDsI=";
+    hash = "sha256-1pNJaNExhcRWDjJenEKp1eJ4wZMFXxwWcmepEt6/p0s=";
   };
 
   build-system = [
