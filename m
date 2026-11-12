From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kafka-python: 3.0.12 -> 3.0.13
Date: Thu, 12 Nov 2026 12:29:31 +0000
Message-ID: <587167.patch.ab5bd2ec2dad@nixpkgs.nixlore.dev>
In-Reply-To: <587167@nixpkgs.nixlore.dev>
References: <587167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587167/commits/ab5bd2ec2dad40815950d182d62edf23b330855e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kafka-python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kafka-python/default.nix b/pkgs/development/python-modules/kafka-python/default.nix
index 035a7c13f17a..20c821a22266 100644
--- a/pkgs/development/python-modules/kafka-python/default.nix
+++ b/pkgs/development/python-modules/kafka-python/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "kafka-python";
-  version = "3.0.12";
+  version = "3.0.13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dpkp";
     repo = "kafka-python";
     tag = finalAttrs.version;
-    hash = "sha256-kgJ8AJ2BFqnjvp8D5lR5ndN/R5WQrHa/triKTs4oHQA=";
+    hash = "sha256-7tfugFMOj1FI3GPYF07o6Bkli//c66iV4ygaAFsof+U=";
   };
 
   build-system = [ setuptools ];
