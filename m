From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.biothings-client: 0.5.0 -> 0.5.1
Date: Sat, 25 Jul 2026 10:21:47 +0000
Message-ID: <545562.patch.ce50901fd289@nixpkgs.nixlore.dev>
In-Reply-To: <545562@nixpkgs.nixlore.dev>
References: <545562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545562/commits/ce50901fd28927af21e6b531b6c988504b156a5f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/biothings-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/biothings-client/default.nix b/pkgs/development/python-modules/biothings-client/default.nix
index c0a2f837de19..77391c9d949d 100644
--- a/pkgs/development/python-modules/biothings-client/default.nix
+++ b/pkgs/development/python-modules/biothings-client/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "biothings-client";
-  version = "0.5.0";
+  version = "0.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "biothings";
     repo = "biothings_client.py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SG664xpajbLLTRfqanqYJhKdZqAOXPTDNBcfCAdlZ5M=";
+    hash = "sha256-cmYLlF4R1nfaGEtSYhexjLbsibMeT/mvD7J4EL4GVss=";
   };
 
   build-system = [ setuptools ];
