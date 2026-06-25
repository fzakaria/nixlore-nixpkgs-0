From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.spotipyfree: 1.9.12 -> 1.9.13
Date: Thu, 25 Jun 2026 01:30:36 +0000
Message-ID: <535119.patch.dc27f0ca8628@nixpkgs.nixlore.dev>
In-Reply-To: <535119@nixpkgs.nixlore.dev>
References: <535119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535119/commits/dc27f0ca862868c0978aa64c33a7f22aba944b9e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spotipyfree/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/spotipyfree/default.nix b/pkgs/development/python-modules/spotipyfree/default.nix
index 7713d203429b..3647ba670a63 100644
--- a/pkgs/development/python-modules/spotipyfree/default.nix
+++ b/pkgs/development/python-modules/spotipyfree/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "spotipyfree";
-  version = "1.9.12";
+  version = "1.9.13";
   pyproject = true;
 
   # no tags on GitHub
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-66SITvhrKd1dJucd626Qy9jW9qZYgH/PWYyto3F4Big=";
+    hash = "sha256-jbeZNoB1Sep73ccJaggFZb2AGq5OSZf6f/OzWwFB+pA=";
   };
 
   build-system = [ setuptools ];
