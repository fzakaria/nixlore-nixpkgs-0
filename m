From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.osmapi: 5.0.0 -> 6.0.0
Date: Mon, 27 Jul 2026 13:09:37 +0000
Message-ID: <546300.patch.22644f462617@nixpkgs.nixlore.dev>
In-Reply-To: <546300@nixpkgs.nixlore.dev>
References: <546300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546300/commits/22644f4626174c3053be9067b0f2bbb3b6a4f570
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/osmapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/osmapi/default.nix b/pkgs/development/python-modules/osmapi/default.nix
index fd0c0bb15d6e..574e91b2304d 100644
--- a/pkgs/development/python-modules/osmapi/default.nix
+++ b/pkgs/development/python-modules/osmapi/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "osmapi";
-  version = "5.0.0";
+  version = "6.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "metaodi";
     repo = "osmapi";
     tag = "v${version}";
-    hash = "sha256-eohhbKcTkgfM6IuQyeiASlCtrqUwb0aFXqUCkDyvsS0=";
+    hash = "sha256-troBx/rTRWmKm/KV49D3ZE4pAnP5TLlJk0LDaznXqw0=";
   };
 
   build-system = [ setuptools ];
