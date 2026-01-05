From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-api-python-client: 2.185.0 -> 2.188.0
Date: Mon, 05 Jan 2026 06:25:04 +0000
Message-ID: <477051.patch.11cac9fd0416@nixpkgs.nixlore.dev>
In-Reply-To: <477051@nixpkgs.nixlore.dev>
References: <477051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477051/commits/11cac9fd04166e344e145ad37d083cf2544f18ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-api-python-client/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-api-python-client/default.nix b/pkgs/development/python-modules/google-api-python-client/default.nix
index 54360a12fd12..baa8204a1c5c 100644
--- a/pkgs/development/python-modules/google-api-python-client/default.nix
+++ b/pkgs/development/python-modules/google-api-python-client/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "google-api-python-client";
-  version = "2.185.0";
+  version = "2.188.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "google-api-python-client";
     tag = "v${version}";
-    hash = "sha256-uItN7P6tZTxEHfma+S0p4grRRnAaIhuTezvJzWjvkfE=";
+    hash = "sha256-m2ODKH0wG1WwOb14ZuCbLQ0cA4QNGkaiQ08ubRVgGj0=";
   };
 
   build-system = [ setuptools ];
