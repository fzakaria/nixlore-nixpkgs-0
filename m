From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.html-sanitizer: 2.7 -> 2.8
Date: Tue, 01 Dec 2026 09:11:50 +0000
Message-ID: <596028.patch.34d700506016@nixpkgs.nixlore.dev>
In-Reply-To: <596028@nixpkgs.nixlore.dev>
References: <596028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596028/commits/34d7005060168e9187c11bb6cf0d9a2e72eefbde
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/html-sanitizer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/html-sanitizer/default.nix b/pkgs/development/python-modules/html-sanitizer/default.nix
index 8988b59ec4d0..a25d453f9071 100644
--- a/pkgs/development/python-modules/html-sanitizer/default.nix
+++ b/pkgs/development/python-modules/html-sanitizer/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "html-sanitizer";
-  version = "2.7";
+  version = "2.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "matthiask";
     repo = "html-sanitizer";
     tag = finalAttrs.version;
-    hash = "sha256-F+af1cyHAKc7FhTBHxc+LHhE46rE0rm23ONIqFIZolo=";
+    hash = "sha256-FMkFYqSTMly1iNA6an3ILcKRJRU8l04pB2ksUoSNg9Q=";
   };
 
   build-system = [ hatchling ];
