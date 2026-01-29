From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] accelergy: unstable-2022-05-03 -> 0.1-unstable-2025-05-26
Date: Thu, 29 Jan 2026 22:58:16 +0000
Message-ID: <485163.patch.39a82f0398a5@nixpkgs.nixlore.dev>
In-Reply-To: <485163@nixpkgs.nixlore.dev>
References: <485163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485163/commits/39a82f0398a5e7722929b83c49a416c51c203ad8
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/accelergy/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ac/accelergy/package.nix b/pkgs/by-name/ac/accelergy/package.nix
index e79178ccbc27..e071addd7197 100644
--- a/pkgs/by-name/ac/accelergy/package.nix
+++ b/pkgs/by-name/ac/accelergy/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication {
   pname = "accelergy";
-  version = "unstable-2022-05-03";
+  version = "0.1-unstable-2025-05-26";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Accelergy-Project";
     repo = "accelergy";
-    rev = "34df8e87a889ae55cecba58992d4573466b40565";
-    hash = "sha256-SRtt1EocHy5fKszpoumC+mOK/qhreoA2/Ff1wcu5WKo=";
+    rev = "6911d15686ee7efdceba7d95605102df4472ae3a";
+    hash = "sha256-YgJbmxJfuw7jk+Ssj5r3cmJYSSepf7aw+Ti3a9brm6o=";
   };
 
   build-system = with python3Packages; [
@@ -25,6 +25,9 @@ python3Packages.buildPythonApplication {
     pyyaml
     yamlordereddictloader
     pyfiglet
+    ruamel-yaml
+    deepdiff
+    jinja2
   ];
 
   passthru.updateScript = unstableGitUpdater {
