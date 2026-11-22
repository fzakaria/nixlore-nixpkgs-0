From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.a2a-sdk: 1.3.0 -> 1.3.1
Date: Sun, 22 Nov 2026 11:19:43 +0000
Message-ID: <591701.patch.76dd59246e93@nixpkgs.nixlore.dev>
In-Reply-To: <591701@nixpkgs.nixlore.dev>
References: <591701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591701/commits/76dd59246e93f2ebb23dbcf4c3f92737cbb08b3b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/a2aproject/a2a-python/compare/v1.3.0...v1.3.1

Changelog: https://github.com/a2aproject/a2a-python/blob/v1.3.1/CHANGELOG.md
---
 pkgs/development/python-modules/a2a-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/a2a-sdk/default.nix b/pkgs/development/python-modules/a2a-sdk/default.nix
index d81d3c28b450..3409cd316f35 100644
--- a/pkgs/development/python-modules/a2a-sdk/default.nix
+++ b/pkgs/development/python-modules/a2a-sdk/default.nix
@@ -38,14 +38,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "a2a-sdk";
-  version = "1.3.0";
+  version = "1.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "a2aproject";
     repo = "a2a-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aos3BkqqGIP3BgfUEE4iTYUavPvw/V+xlIpfdypkMdw=";
+    hash = "sha256-MoLhWZrtAB4tJypxliPCC6AWgdE6doMRk2SckFI4kWo=";
   };
 
   build-system = [
