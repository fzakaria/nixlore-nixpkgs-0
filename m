From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lyngdorf: 2.2.1 -> 2.3.0
Date: Wed, 18 Nov 2026 06:23:07 +0000
Message-ID: <589769.patch.1c086c58b6da@nixpkgs.nixlore.dev>
In-Reply-To: <589769@nixpkgs.nixlore.dev>
References: <589769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589769/commits/1c086c58b6da275e5764bcc9670ba5337dd0e37e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lyngdorf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lyngdorf/default.nix b/pkgs/development/python-modules/lyngdorf/default.nix
index 357e81982d59..28c93b517b1d 100644
--- a/pkgs/development/python-modules/lyngdorf/default.nix
+++ b/pkgs/development/python-modules/lyngdorf/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lyngdorf";
-  version = "2.2.1";
+  version = "2.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fishloa";
     repo = "lyngdorf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bCQKKr8woaFM06DYbGz5RmRtZzwQk1MAmYrSIZTzAn8=";
+    hash = "sha256-N9bKFHpZF9PR8W+WpWy+rza9lVA7bRdIr/7hK+VE9EM=";
   };
 
   build-system = [ poetry-core ];
