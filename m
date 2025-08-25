From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.opensfm: odm-4-unstable-2026-07-01 -> odm-4-unstable-2026-07-13
Date: Mon, 25 Aug 2025 07:12:22 +0000
Message-ID: <436700.patch.f3a062f38fa8@nixpkgs.nixlore.dev>
In-Reply-To: <436700@nixpkgs.nixlore.dev>
References: <436700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436700/commits/f3a062f38fa84802d05149fdd8e3c1db141d9c35
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/opensfm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
index c1b4583a80c7..e26fdaeddaf2 100644
--- a/pkgs/development/python-modules/opensfm/default.nix
+++ b/pkgs/development/python-modules/opensfm/default.nix
@@ -53,15 +53,15 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "opensfm";
-  version = "odm-4-unstable-2026-07-01";
+  version = "odm-4-unstable-2026-07-13";
   pyproject = true;
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "mapillary";
     repo = "OpenSfM";
-    rev = "a677b6f0648ff3caf439aebbe9aad0ca8abc175b";
-    hash = "sha256-Bxpfaj87N2QxP/AczpP3fOl6G8ciMJq5jaaIn7oGR9g=";
+    rev = "238744cdf3b5d50149c50d136a87f7fea25ad5cd";
+    hash = "sha256-3T9wjuuN5AjM/MtSo3xGoHJcvXOI8Keyxcqv7BQavlw=";
   };
 
   patches = [
