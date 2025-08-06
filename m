From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dvc-studio-client: 0.21.0 -> 0.22.0
Date: Wed, 06 Aug 2025 12:38:44 +0000
Message-ID: <431449.patch.f3c2a4e47423@nixpkgs.nixlore.dev>
In-Reply-To: <431449@nixpkgs.nixlore.dev>
References: <431449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431449/commits/f3c2a4e47423e81ef8cf801383af971a7fb0b8d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dvc-studio-client/default.nix            | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/dvc-studio-client/default.nix b/pkgs/development/python-modules/dvc-studio-client/default.nix
index ea11566ec17d..64a77130f92b 100644
--- a/pkgs/development/python-modules/dvc-studio-client/default.nix
+++ b/pkgs/development/python-modules/dvc-studio-client/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "dvc-studio-client";
-  version = "0.21.0";
+  version = "0.22.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "iterative";
     repo = "dvc-studio-client";
     tag = version;
-    hash = "sha256-SCRMBZKOt8JtDi5aGgk6TCxetvG3QU1jOv6U5/6ChTE=";
+    hash = "sha256-pMjLbtsUD0fj4OcJI8FufQRYe7HJ0S8z1jYK0Ri7uWA=";
   };
 
   build-system = [ setuptools-scm ];
@@ -41,7 +41,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Library to post data from DVC/DVCLive to Iterative Studio";
     homepage = "https://github.com/iterative/dvc-studio-client";
-    changelog = "https://github.com/iterative/dvc-studio-client/releases/tag/${version}";
+    changelog = "https://github.com/iterative/dvc-studio-client/releases/tag/${src.tag}";
     license = licenses.asl20;
     maintainers = with maintainers; [ melling ];
   };
