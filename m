From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.aiosendspin: 1.2.0 -> 2.1.0
Date: Sat, 17 Jan 2026 00:13:38 +0000
Message-ID: <480857.patch.e145b863c73a@nixpkgs.nixlore.dev>
In-Reply-To: <480857@nixpkgs.nixlore.dev>
References: <480857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480857/commits/e145b863c73abe9332b6214219375cda4f7234b5
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Sendspin/aiosendspin/releases/tag/2.0.0

https://github.com/Sendspin/aiosendspin/releases/tag/2.0.1

https://github.com/Sendspin/aiosendspin/releases/tag/2.1.0

diff: https://github.com/Sendspin/aiosendspin/compare/1.2.0...2.1.0
---
 pkgs/development/python-modules/aiosendspin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiosendspin/default.nix b/pkgs/development/python-modules/aiosendspin/default.nix
index 148de20f5905..aba70a364c09 100644
--- a/pkgs/development/python-modules/aiosendspin/default.nix
+++ b/pkgs/development/python-modules/aiosendspin/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "aiosendspin";
-  version = "1.2.0";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Sendspin";
     repo = "aiosendspin";
     tag = version;
-    hash = "sha256-3vTEfXeFqouPswRKST/9U7yg9ah7J9m2KAMoxaBZNR0=";
+    hash = "sha256-9VhNtfXH2r/cGkscz51PIK2/66pPOGv0S0IpO0wFvO4=";
   };
 
   # https://github.com/Sendspin/aiosendspin/blob/1.2.0/pyproject.toml#L7
