From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nextdns: 5.2.0 -> 5.3.0
Date: Tue, 24 Nov 2026 08:09:51 +0000
Message-ID: <592472.patch.b43d219995f9@nixpkgs.nixlore.dev>
In-Reply-To: <592472@nixpkgs.nixlore.dev>
References: <592472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592472/commits/b43d219995f9be982ad2bc7abfb7804181ca922b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nextdns/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nextdns/default.nix b/pkgs/development/python-modules/nextdns/default.nix
index 8e43f9f3312b..d2bc5ef1921c 100644
--- a/pkgs/development/python-modules/nextdns/default.nix
+++ b/pkgs/development/python-modules/nextdns/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nextdns";
-  version = "5.2.0";
+  version = "5.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bieniu";
     repo = "nextdns";
     tag = finalAttrs.version;
-    hash = "sha256-Z/t2bqiDOfl6QbKAUPUEawNDB9de9hbkzWbDvhTL1T4=";
+    hash = "sha256-vw2dO2ImReTQeXozODBv9j5Rh+s9NC8i2d4Lpksh0cM=";
   };
 
   build-system = [ setuptools ];
