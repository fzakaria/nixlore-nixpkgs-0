From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.twilio: 9.13.1 -> 9.14.0
Date: Sun, 06 Dec 2026 15:57:00 +0000
Message-ID: <598353.patch.d214edbc2a92@nixpkgs.nixlore.dev>
In-Reply-To: <598353@nixpkgs.nixlore.dev>
References: <598353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598353/commits/d214edbc2a92afb8ff23b3faaa528dd90138a13f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/twilio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/twilio/default.nix b/pkgs/development/python-modules/twilio/default.nix
index 6e4d9132169d..601d67a3a63f 100644
--- a/pkgs/development/python-modules/twilio/default.nix
+++ b/pkgs/development/python-modules/twilio/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "twilio";
-  version = "9.13.1";
+  version = "9.14.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "twilio";
     repo = "twilio-python";
     tag = finalAttrs.version;
-    hash = "sha256-UNZCYAFtYjep/qUXJmhnVsjjACSE6QPdM6FgqiBkfhU=";
+    hash = "sha256-S+WHzNpRqrqAn2TPaRGeWNyq3T27VNbjheoOkjO2pRM=";
   };
 
   # https://github.com/twilio/twilio-python/pull/919
