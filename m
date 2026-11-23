From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.env-canada: 0.20.5 -> 0.20.7
Date: Mon, 23 Nov 2026 10:40:21 +0000
Message-ID: <592061.patch.e40bd25ac443@nixpkgs.nixlore.dev>
In-Reply-To: <592061@nixpkgs.nixlore.dev>
References: <592061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592061/commits/e40bd25ac443a4673ce43fa3ad66b9154ecb31ac
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/michaeldavie/env_canada/compare/v0.20.5...v0.20.7

Changelog: https://github.com/michaeldavie/env_canada/blob/v0.20.7/CHANGELOG.md
---
 pkgs/development/python-modules/env-canada/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/env-canada/default.nix b/pkgs/development/python-modules/env-canada/default.nix
index 5c3c15cbad92..6aad1d8f5e34 100644
--- a/pkgs/development/python-modules/env-canada/default.nix
+++ b/pkgs/development/python-modules/env-canada/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "env-canada";
-  version = "0.20.5";
+  version = "0.20.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "michaeldavie";
     repo = "env_canada";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pgZ4LE7Yd+qdNkQzr/1hxvbR94GHxCiBtUm5JeR7X9Y=";
+    hash = "sha256-WcjVKmW0vEwL2F4NsM4saENwbyrsn9SJ92Hmyl8jY6I=";
   };
 
   build-system = [ setuptools ];
