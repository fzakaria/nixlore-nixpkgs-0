From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.melange:_6.0.0_=E2=86=92_6.0.1?=
Date: Wed, 03 Dec 2025 06:26:40 +0000
Message-ID: <467385.patch.b5244d3cde1c@nixpkgs.nixlore.dev>
In-Reply-To: <467385@nixpkgs.nixlore.dev>
References: <467385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467385/commits/b5244d3cde1cfacba6125e20c1ade4ecef2040fb
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/melange/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/ocaml/melange/default.nix b/pkgs/development/tools/ocaml/melange/default.nix
index 8352e41011f1..6e0139729635 100644
--- a/pkgs/development/tools/ocaml/melange/default.nix
+++ b/pkgs/development/tools/ocaml/melange/default.nix
@@ -23,13 +23,13 @@ let
   versionHash =
     if lib.versionAtLeast ocaml.version "5.4" then
       {
-        version = "6.0.0-54";
-        hash = "sha256-689OK37ObYhopfcaJ3AmkScGC4lCu3ZOTEM6N+Npvzs=";
+        version = "6.0.1-54";
+        hash = "sha256-bV5TD8qlLt7wQdm9W0TyhDDBFFo/PdJXGgiscnsBFmc=";
       }
     else if lib.versionAtLeast ocaml.version "5.3" then
       {
-        version = "6.0.0-53";
-        hash = "sha256-jPTQvV095BPB4EDepwGJTZ9sB/60VTO4YJTj2wI39jc=";
+        version = "6.0.1-53";
+        hash = "sha256-e1/RIsFsKeAbc2wgQf1Hhta+nyAXIuEP7uatXrU9cLs=";
       }
     else if lib.versionAtLeast ocaml.version "5.2" then
       {
