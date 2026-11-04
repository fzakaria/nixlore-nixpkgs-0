From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] json-repair: 0.64.1 -> 0.64.4
Date: Wed, 04 Nov 2026 04:01:35 +0000
Message-ID: <582980.patch.68b6c248e7e9@nixpkgs.nixlore.dev>
In-Reply-To: <582980@nixpkgs.nixlore.dev>
References: <582980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582980/commits/68b6c248e7e9a0a335b1c220acaae66bca0c0906
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/json-repair/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/json-repair/default.nix b/pkgs/development/python-modules/json-repair/default.nix
index 7b0cbe872a26..c20de2a580e7 100644
--- a/pkgs/development/python-modules/json-repair/default.nix
+++ b/pkgs/development/python-modules/json-repair/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "json-repair";
-  version = "0.64.1";
+  version = "0.64.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mangiucugna";
     repo = "json_repair";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ceWp6dz8YovvktIUIOAUP5pUIrBGbwiik9LaClRzLmo=";
+    hash = "sha256-I29YHGSxYGdTwszJisN5CYb9atZlnQnEXimBA4dDUME=";
   };
 
   build-system = [ setuptools ];
