From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.yardstick: 0.16.1 -> 0.16.2
Date: Mon, 27 Apr 2026 12:50:57 +0000
Message-ID: <514013.patch.67bfd7ba4108@nixpkgs.nixlore.dev>
In-Reply-To: <514013@nixpkgs.nixlore.dev>
References: <514013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514013/commits/67bfd7ba410832243d0934bfd38f20b2cc0d3d23
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/anchore/yardstick/compare/v0.16.1...v0.16.2

Changelog: https://github.com/anchore/yardstick/releases/tag/v0.16.2
---
 pkgs/development/python-modules/yardstick/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yardstick/default.nix b/pkgs/development/python-modules/yardstick/default.nix
index 315df02cd4e4..197cb394b6a1 100644
--- a/pkgs/development/python-modules/yardstick/default.nix
+++ b/pkgs/development/python-modules/yardstick/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "yardstick";
-  version = "0.16.1";
+  version = "0.16.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "anchore";
     repo = "yardstick";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4Kwgm2gmgOam7AVzlGYT3QhAyJf14h3pZohrhbzprpg=";
+    hash = "sha256-jKf1LH+YLRuds/5SKSgKm8PbI9OvkxgBhm5vOmg5EU0=";
   };
 
   build-system = [
