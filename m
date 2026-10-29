From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.moonraker-api: 2.0.6 -> 4.0.0
Date: Thu, 29 Oct 2026 18:20:42 +0000
Message-ID: <580626.patch.a8bd63ddaded@nixpkgs.nixlore.dev>
In-Reply-To: <580626@nixpkgs.nixlore.dev>
References: <580626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580626/commits/a8bd63ddaded26986f7fabb94e93cc969cdf1c54
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/development/python-modules/moonraker-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/moonraker-api/default.nix b/pkgs/development/python-modules/moonraker-api/default.nix
index 0465fb825c0d..9d13fc1ca83f 100644
--- a/pkgs/development/python-modules/moonraker-api/default.nix
+++ b/pkgs/development/python-modules/moonraker-api/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "moonraker-api";
-  version = "2.0.6";
+  version = "4.0.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "cmroche";
     repo = "moonraker-api";
     tag = "v${version}";
-    hash = "sha256-AwSHF9BbxKBXIQdG4OX1vYYP/ST4jSz3uMMDUx0MSEg=";
+    hash = "sha256-I+/c3dVVuNGKWztVsEKi2AErACbhQoU8ZE3ye9B2HxM=";
   };
 
   postPatch = ''
