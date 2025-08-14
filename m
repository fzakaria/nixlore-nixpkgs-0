From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meerk40t: 0.9.7930 -> 0.9.8000
Date: Thu, 14 Aug 2025 23:55:45 +0000
Message-ID: <433842.patch.24dcd731ff91@nixpkgs.nixlore.dev>
In-Reply-To: <433842@nixpkgs.nixlore.dev>
References: <433842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433842/commits/24dcd731ff919d6762896301dcc9b79c7eae4d6e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meerk40t/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/meerk40t/package.nix b/pkgs/by-name/me/meerk40t/package.nix
index 810655eb1d47..82ed2e612e6c 100644
--- a/pkgs/by-name/me/meerk40t/package.nix
+++ b/pkgs/by-name/me/meerk40t/package.nix
@@ -9,14 +9,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "MeerK40t";
-  version = "0.9.7930";
+  version = "0.9.8000";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "meerk40t";
     repo = "MeerK40t";
     tag = version;
-    hash = "sha256-7igY6qEHDUAyyKK+T0WFNfGPYy8VnMLYaWHyBE8EMSs=";
+    hash = "sha256-KvXX4s+oKj7nksQyb4U827A2JQ1z6hwrBxBAg4RfW8s=";
   };
 
   nativeBuildInputs = [
@@ -76,7 +76,7 @@ python3Packages.buildPythonApplication rec {
   '';
 
   meta = {
-    changelog = "https://github.com/meerk40t/meerk40t/releases/tag/${version}";
+    changelog = "https://github.com/meerk40t/meerk40t/releases/tag/${src.tag}";
     description = "MeerK40t LaserCutter Software";
     mainProgram = "meerk40t";
     homepage = "https://github.com/meerk40t/meerk40t";
