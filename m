From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apprise: 2.1.0 -> 2.2.0
Date: Mon, 16 Nov 2026 06:17:03 +0000
Message-ID: <588911.patch.643b3c2d49b1@nixpkgs.nixlore.dev>
In-Reply-To: <588911@nixpkgs.nixlore.dev>
References: <588911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588911/commits/643b3c2d49b1a389375882cca94b14d39faab1ed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/apprise/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/apprise/default.nix b/pkgs/development/python-modules/apprise/default.nix
index 5e12b40786ae..323275d153b9 100644
--- a/pkgs/development/python-modules/apprise/default.nix
+++ b/pkgs/development/python-modules/apprise/default.nix
@@ -23,12 +23,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "apprise";
-  version = "2.1.0";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-frRTsx835rJEmbSDIL+dMlA4u7EhbiTqe6r3OwYjQcU=";
+    hash = "sha256-cROCt8Nm5XUnaGPacvVHPjTbFzWpmA9t9GSzN6gAPrw=";
   };
 
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
