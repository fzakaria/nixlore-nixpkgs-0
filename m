From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.limits: 5.6.0 -> 5.8.0
Date: Thu, 05 Feb 2026 23:00:43 +0000
Message-ID: <487455.patch.c9a5ce669cb9@nixpkgs.nixlore.dev>
In-Reply-To: <487455@nixpkgs.nixlore.dev>
References: <487455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487455/commits/c9a5ce669cb9b96d3b02204afe03b99ae0c58a5b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/limits/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/limits/default.nix b/pkgs/development/python-modules/limits/default.nix
index 999c73d851e7..6d5eae15b9bf 100644
--- a/pkgs/development/python-modules/limits/default.nix
+++ b/pkgs/development/python-modules/limits/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage rec {
   pname = "limits";
-  version = "5.6.0";
+  version = "5.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "alisaifee";
     repo = "limits";
     tag = version;
-    hash = "sha256-JmxoFc+AWV4qLgexpAysMGRKx2Q6K6AqNoaGkWU28Ro=";
+    hash = "sha256-svCvfQcidmfTPpe/GPrPxDhIPbmyoeIlXBR2vttTyHI=";
     postFetch = ''
       rm "$out/limits/_version.pyi"
     '';
