From: "Qubic" <77882752+AwesomeQubic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sherlock: 0.15.0 -> 0.16.0
Date: Tue, 23 Dec 2025 13:08:29 +0000
Message-ID: <473575.patch.8de57893bacf@nixpkgs.nixlore.dev>
In-Reply-To: <473575@nixpkgs.nixlore.dev>
References: <473575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473575/commits/8de57893bacf38b0a1c391c7075acedd4617a24c
X-GitHub-Login: AwesomeQubic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

	zmieniono:       pkgs/by-name/sh/sherlock/package.nix
---
 pkgs/by-name/sh/sherlock/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/sherlock/package.nix b/pkgs/by-name/sh/sherlock/package.nix
index c873e26e70ea..744fbc9bb215 100644
--- a/pkgs/by-name/sh/sherlock/package.nix
+++ b/pkgs/by-name/sh/sherlock/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "sherlock";
-  version = "0.15.0";
+  version = "0.16.0";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "sherlock-project";
     repo = "sherlock";
     tag = "v${version}";
-    hash = "sha256-+fQDvvwsLpiEvy+vC49AzlOA/KaKrhhpS97sZvFbpLA=";
+    hash = "sha256-MP/INeD/dkS0lwACa9g3JqROuOinfr3LKmxjHnVUOdk=";
   };
 
   patches = [
@@ -57,6 +57,7 @@ python3.pkgs.buildPythonApplication rec {
   '';
 
   nativeCheckInputs = with python3.pkgs; [
+    rstr
     pytestCheckHook
     poetry-core
     jsonschema
