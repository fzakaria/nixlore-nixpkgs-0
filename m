From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.json-repair: 0.64.1 -> 0.64.2
Date: Sat, 17 Oct 2026 04:32:31 +0000
Message-ID: <575124.patch.452cc3e251d9@nixpkgs.nixlore.dev>
In-Reply-To: <575124@nixpkgs.nixlore.dev>
References: <575124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575124/commits/452cc3e251d9df97e6d5adbf527bf378f657ded3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/json-repair/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/json-repair/default.nix b/pkgs/development/python-modules/json-repair/default.nix
index 7b0cbe872a26..77ec4e5cd74c 100644
--- a/pkgs/development/python-modules/json-repair/default.nix
+++ b/pkgs/development/python-modules/json-repair/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "json-repair";
-  version = "0.64.1";
+  version = "0.64.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mangiucugna";
     repo = "json_repair";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ceWp6dz8YovvktIUIOAUP5pUIrBGbwiik9LaClRzLmo=";
+    hash = "sha256-js9KRFEHEfNV5qjEq48ACTncHtRZbdVu7QbA974g6EY=";
   };
 
   build-system = [ setuptools ];
