From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ha-garmin: 0.1.33 -> 0.1.36
Date: Tue, 18 Aug 2026 10:37:45 +0000
Message-ID: <553871.patch.afc718b7e0b5@nixpkgs.nixlore.dev>
In-Reply-To: <553871@nixpkgs.nixlore.dev>
References: <553871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553871/commits/afc718b7e0b5daaa8fd29c528a01ccf6f704ba99
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ha-garmin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ha-garmin/default.nix b/pkgs/development/python-modules/ha-garmin/default.nix
index 7fd0e99e8277..ebc81be94137 100644
--- a/pkgs/development/python-modules/ha-garmin/default.nix
+++ b/pkgs/development/python-modules/ha-garmin/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ha-garmin";
-  version = "0.1.33";
+  version = "0.1.36";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cyberjunky";
     repo = "ha-garmin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7Db4JntG2gmghHwoxqpjboRs3sNz4qVCEvdDewqTj2k=";
+    hash = "sha256-3KKvrLZ9SB5JToHGvWgkazKOk8MPUpsFFZrC6kBi3Jw=";
   };
 
   build-system = [ setuptools ];
