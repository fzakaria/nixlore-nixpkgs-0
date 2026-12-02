From: "Noi0103" <noi0103@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openexr: 3.4.18 -> 3.4.19
Date: Wed, 02 Dec 2026 11:46:53 +0000
Message-ID: <596568.patch.1cfef005feaf@nixpkgs.nixlore.dev>
In-Reply-To: <596568@nixpkgs.nixlore.dev>
References: <596568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596568/commits/1cfef005feaf3188a2a83e90f47c079c8c0a10f3
X-GitHub-Login: Noi0103
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/AcademySoftwareFoundation/openexr/releases/tag/v3.4.19

Not-cherry-picked-because: unstable increased minor version and skipped these patch versions
---
 pkgs/development/libraries/openexr/3.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openexr/3.nix b/pkgs/development/libraries/openexr/3.nix
index cf0b60980a4a..d7e9275051f9 100644
--- a/pkgs/development/libraries/openexr/3.nix
+++ b/pkgs/development/libraries/openexr/3.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation rec {
   pname = "openexr";
-  version = "3.4.18";
+  version = "3.4.19";
 
   src = fetchFromGitHub {
     owner = "AcademySoftwareFoundation";
     repo = "openexr";
     rev = "v${version}";
-    hash = "sha256-nROK7YE6lK3JSGExB05y9MBdeQZAjv+E+SS2iC3YQ1M=";
+    hash = "sha256-E4J6TiSjWl7imN55lcJ0jRyHtTCYt1jWF3jX9CWghq4=";
   };
 
   outputs = [
