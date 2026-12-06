From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.automate-home: 0.9.1-unstable-2026-11-15 -> 0.9.1
Date: Sun, 06 Dec 2026 06:41:29 +0000
Message-ID: <598222.patch.2deaaaed9797@nixpkgs.nixlore.dev>
In-Reply-To: <598222@nixpkgs.nixlore.dev>
References: <598222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598222/commits/2deaaaed979700cc5d90e10ad5dcd5603170b7d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/automate-home/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/automate-home/default.nix b/pkgs/development/python-modules/automate-home/default.nix
index 0db186c9caa3..cccb81a2c0ac 100644
--- a/pkgs/development/python-modules/automate-home/default.nix
+++ b/pkgs/development/python-modules/automate-home/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "automate-home";
-  version = "0.9.1-unstable-2026-11-15";
+  version = "0.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
