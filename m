From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.alibabacloud-credentials-api: 1.0.0 -> 1.0.1
Date: Thu, 25 Jun 2026 10:33:27 +0000
Message-ID: <535229.patch.796e712f70c6@nixpkgs.nixlore.dev>
In-Reply-To: <535229@nixpkgs.nixlore.dev>
References: <535229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535229/commits/796e712f70c60eeae5fdbebc5fa97e997fa1da0d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../alibabacloud-credentials-api/default.nix               | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-credentials-api/default.nix b/pkgs/development/python-modules/alibabacloud-credentials-api/default.nix
index dfd6acf241bc..f4b886370051 100644
--- a/pkgs/development/python-modules/alibabacloud-credentials-api/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-credentials-api/default.nix
@@ -7,12 +7,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-credentials-api";
-  version = "1.0.0";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-jDQAONkE8CGNchSo9AiMMZEr/PJ5ryy8fZvkiXqX3S8=";
+    pname = "alibabacloud_credentials_api";
+    inherit (finalAttrs) version;
+    hash = "sha256-jqBmimVY9pVrjSCy5WHRmoDqKcIs9WowBNQ0skqYGzY=";
   };
 
   build-system = [ setuptools ];
