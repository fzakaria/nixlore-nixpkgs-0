From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.obspy: 1.5.1 -> 1.5.2
Date: Sun, 22 Nov 2026 07:36:39 +0000
Message-ID: <591625.patch.a03d84b74b24@nixpkgs.nixlore.dev>
In-Reply-To: <591625@nixpkgs.nixlore.dev>
References: <591625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591625/commits/a03d84b74b24d7fdd332f86cef643a80969d02a1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/obspy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/obspy/default.nix b/pkgs/development/python-modules/obspy/default.nix
index b088eeef902b..a687e7f21ff6 100644
--- a/pkgs/development/python-modules/obspy/default.nix
+++ b/pkgs/development/python-modules/obspy/default.nix
@@ -29,14 +29,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "obspy";
-  version = "1.5.1";
+  version = "1.5.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "obspy";
     repo = "obspy";
     tag = finalAttrs.version;
-    hash = "sha256-bR1+0ohf6kS5nOTC8INuFesFRc+fsnjYZFEzZpuV2i4=";
+    hash = "sha256-qloUNgseQfHEYeRorYwigbSh5s6I4ZAuvS7sN4+wPII=";
   };
 
   postPatch =
