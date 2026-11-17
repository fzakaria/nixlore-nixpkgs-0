From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.avwx-engine: 1.9.10 -> 1.9.11
Date: Tue, 17 Nov 2026 00:02:16 +0000
Message-ID: <589249.patch.93ae01c749c7@nixpkgs.nixlore.dev>
In-Reply-To: <589249@nixpkgs.nixlore.dev>
References: <589249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589249/commits/93ae01c749c7ab9ed4352cbabcadf9933691bea1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/avwx-rest/avwx-engine/compare/1.9.10...1.9.11

Changelog: https://github.com/avwx-rest/avwx-engine/blob/1.9.11/changelog.md
---
 pkgs/development/python-modules/avwx-engine/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/avwx-engine/default.nix b/pkgs/development/python-modules/avwx-engine/default.nix
index f1a1893ac39b..d8011aed6e0e 100644
--- a/pkgs/development/python-modules/avwx-engine/default.nix
+++ b/pkgs/development/python-modules/avwx-engine/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "avwx-engine";
-  version = "1.9.10";
+  version = "1.9.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "avwx-rest";
     repo = "avwx-engine";
     tag = finalAttrs.version;
-    hash = "sha256-NkyZZVsw3hrsAkbHDYryCNYv+3Vg+1UanYymzUY/k+M=";
+    hash = "sha256-0YaVF8oNzuEDhWeICb3lNanYIMUV8jfIUDK6VZWDV48=";
   };
 
   build-system = [ hatchling ];
