From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-pubsub: 2.41.0 -> 2.43.0
Date: Fri, 30 Oct 2026 15:55:29 +0000
Message-ID: <581029.patch.272372c7b3eb@nixpkgs.nixlore.dev>
In-Reply-To: <581029@nixpkgs.nixlore.dev>
References: <581029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581029/commits/272372c7b3eb5fdde4d22a09e80866772cc90a55
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/googleapis/google-cloud-python/blob/google-cloud-pubsub-v2.43.0/packages/google-cloud-pubsub/CHANGELOG.md
---
 .../python-modules/google-cloud-pubsub/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-cloud-pubsub/default.nix b/pkgs/development/python-modules/google-cloud-pubsub/default.nix
index b4769d226558..db1c206d04bf 100644
--- a/pkgs/development/python-modules/google-cloud-pubsub/default.nix
+++ b/pkgs/development/python-modules/google-cloud-pubsub/default.nix
@@ -20,13 +20,13 @@
 
 buildPythonPackage rec {
   pname = "google-cloud-pubsub";
-  version = "2.41.0";
+  version = "2.43.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "google_cloud_pubsub";
     inherit version;
-    hash = "sha256-THtCwjwUV1Q2ZewWLXXguhsdTJitzJx1PzUXFk95N9c=";
+    hash = "sha256-mg4Bh2Ak7NXhAaPEHNZ/pQ7wxOOapW9TuBUkWZ+Q40Y=";
   };
 
   build-system = [ setuptools ];
