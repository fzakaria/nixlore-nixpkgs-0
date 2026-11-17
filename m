From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rocketchat-api: 3.7.1 -> 3.8.0
Date: Tue, 17 Nov 2026 14:17:52 +0000
Message-ID: <589530.patch.b39efc5fb34d@nixpkgs.nixlore.dev>
In-Reply-To: <589530@nixpkgs.nixlore.dev>
References: <589530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589530/commits/b39efc5fb34d393f55fcb3e5a48ccc305df8ca8a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rocketchat-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rocketchat-api/default.nix b/pkgs/development/python-modules/rocketchat-api/default.nix
index ccabc3a2d35f..b45e5f8f0612 100644
--- a/pkgs/development/python-modules/rocketchat-api/default.nix
+++ b/pkgs/development/python-modules/rocketchat-api/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "rocketchat-api";
-  version = "3.7.1";
+  version = "3.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jadolg";
     repo = "rocketchat_API";
     tag = finalAttrs.version;
-    hash = "sha256-hAm67dEHXQy3huW9hFxxdVuEdqpgZpjuZMYM3KVq3GA=";
+    hash = "sha256-Huf/nLRDRI4X/j9XbnyCadMx+bEsVTA7aB99QhQNlNU=";
   };
 
   build-system = [
