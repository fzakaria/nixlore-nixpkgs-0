From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-pubsub: 2.41.0 -> 2.43.0
Date: Fri, 09 Oct 2026 02:37:15 +0000
Message-ID: <571959.patch.608d75e388c3@nixpkgs.nixlore.dev>
In-Reply-To: <571959@nixpkgs.nixlore.dev>
References: <571959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571959/commits/608d75e388c39c78781d215e8423201bbe007b2a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
