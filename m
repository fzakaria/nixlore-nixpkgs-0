From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.datadog: 0.53.0 -> 0.54.0
Date: Wed, 23 Sep 2026 18:22:34 +0000
Message-ID: <566283.patch.eea5fb1256bd@nixpkgs.nixlore.dev>
In-Reply-To: <566283@nixpkgs.nixlore.dev>
References: <566283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566283/commits/eea5fb1256bdcb73c52827acd9f2652a4a33fb46
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datadog/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/datadog/default.nix b/pkgs/development/python-modules/datadog/default.nix
index 20c2ff788f81..e558eb0a14cf 100644
--- a/pkgs/development/python-modules/datadog/default.nix
+++ b/pkgs/development/python-modules/datadog/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "datadog";
-  version = "0.53.0";
+  version = "0.54.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "DataDog";
     repo = "datadogpy";
     tag = "v${version}";
-    hash = "sha256-CCbeHDaRg+BV+nwoLbrhMUqtWFkjbvyq1XHAEtkXgW4=";
+    hash = "sha256-ngSg+Z+jJr/fvcj3NjLIoWZmVziCwyFPzg8TZfFl+Yw=";
   };
 
   build-system = [ hatchling ];
