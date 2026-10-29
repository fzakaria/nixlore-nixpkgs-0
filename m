From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.pycketcasts: 1.0.1 -> 0-unstable-2022-07-12
Date: Thu, 29 Oct 2026 03:10:13 +0000
Message-ID: <580361.patch.bdbe7da5db43@nixpkgs.nixlore.dev>
In-Reply-To: <580361@nixpkgs.nixlore.dev>
References: <580361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580361/commits/bdbe7da5db43b2f0eccd1ce33a964772ab4f0ba4
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycketcasts/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pycketcasts/default.nix b/pkgs/development/python-modules/pycketcasts/default.nix
index 9826b841fc2a..85ba8d3139e0 100644
--- a/pkgs/development/python-modules/pycketcasts/default.nix
+++ b/pkgs/development/python-modules/pycketcasts/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage {
   pname = "pycketcasts";
-  version = "1.0.1";
+  version = "0-unstable-2022-07-12";
   pyproject = true;
 
   src = fetchFromCodeberg {
     owner = "nwithan8";
     repo = "pycketcasts";
-    rev = "8211de74fada8854bb0775fac6780a2205bb7cf2";
+    rev = "b80cd20f8afd32c37c141829f878ae83324b3a1f";
     hash = "sha256-O4j89fE7fYPthhCH8b2gGskkelEA4mU6GvSbKIl+4Mk=";
   };
 
