From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.splunk-sdk: 3.0.1 -> 3.0.2
Date: Wed, 02 Dec 2026 10:03:37 +0000
Message-ID: <596530.patch.8d98e0358a1a@nixpkgs.nixlore.dev>
In-Reply-To: <596530@nixpkgs.nixlore.dev>
References: <596530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596530/commits/8d98e0358a1a249886a6cf58b3dce2a36570973b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/splunk-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/splunk-sdk/default.nix b/pkgs/development/python-modules/splunk-sdk/default.nix
index 6f3dec60d8f0..3d75c4aef571 100644
--- a/pkgs/development/python-modules/splunk-sdk/default.nix
+++ b/pkgs/development/python-modules/splunk-sdk/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "splunk-sdk";
-  version = "3.0.1";
+  version = "3.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "splunk";
     repo = "splunk-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-wVndu+f7+6hWSnNZSZatTVuRxjZDA8o9MKMB3QzEOZQ=";
+    hash = "sha256-q3deGCV/txFpmkjGmslsxyM5wzSNzw9SdkrUqeiR08U=";
   };
 
   build-system = [ setuptools ];
