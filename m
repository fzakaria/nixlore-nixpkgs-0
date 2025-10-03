From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.specfile: 0.37.0 -> 0.37.1
Date: Fri, 03 Oct 2025 23:12:03 +0000
Message-ID: <448374.patch.3f930b4e5822@nixpkgs.nixlore.dev>
In-Reply-To: <448374@nixpkgs.nixlore.dev>
References: <448374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448374/commits/3f930b4e58222c9338dfe21c47138a18782ed085
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/packit/specfile/compare/0.37.0...0.37.1

Changelog: https://github.com/packit/specfile/blob/0.37.1/CHANGELOG.md
---
 pkgs/development/python-modules/specfile/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/specfile/default.nix b/pkgs/development/python-modules/specfile/default.nix
index 22092c5fa54d..ce46f03eea0f 100644
--- a/pkgs/development/python-modules/specfile/default.nix
+++ b/pkgs/development/python-modules/specfile/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "specfile";
-  version = "0.37.0";
+  version = "0.37.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "packit";
     repo = "specfile";
     tag = version;
-    hash = "sha256-gYbnbs2mkQghQ0Zvenal5bEYObLpDB3Xu4kO9oqi0Ms=";
+    hash = "sha256-phzvQs49AC9SbmcQHWprfjHssF0ughDJ9KKVnUEB/gg=";
   };
 
   build-system = [
